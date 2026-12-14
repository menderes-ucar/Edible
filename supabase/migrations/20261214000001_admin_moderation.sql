-- Edible: admin / moderation system.
--
-- Adds:
--   * admin_users            who may use the admin panel (checked on the SERVER)
--   * user_bans              timed / permanent bans with a reason
--   * moderation_audit_log   who did what, when
--   * place_photo_suggestions user-suggested photos for existing places (pre-moderated)
--   * admin_* RPCs           every one starts with an admin check
--   * ban enforcement        community posts / images / storage, DMs, suggestions
--
-- Existing report tables are reused as-is (only nullable columns are added):
--   user_reports, community_post_reports, content_reports, place_suggestions
--
-- After running this file, run supabase/admin_bootstrap.sql once to make
-- yourself an admin.

-- ---------------------------------------------------------------------------
-- 0) Extra columns on existing report tables (all nullable, backwards compatible)
-- ---------------------------------------------------------------------------
alter table public.user_reports
  add column if not exists resolved_by uuid references auth.users(id) on delete set null,
  add column if not exists resolution_note text;

alter table public.community_post_reports
  add column if not exists resolved_by uuid references auth.users(id) on delete set null,
  add column if not exists resolution_note text;

alter table public.content_reports
  add column if not exists resolved_by uuid references auth.users(id) on delete set null,
  add column if not exists resolution_note text;

alter table public.place_suggestions
  add column if not exists reviewed_by uuid references auth.users(id) on delete set null;

-- ---------------------------------------------------------------------------
-- 1) Core tables
-- ---------------------------------------------------------------------------
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.admin_users enable row level security;
revoke all on table public.admin_users from public, anon, authenticated;

create table if not exists public.user_bans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  reason text not null check (char_length(trim(reason)) between 3 and 500),
  banned_by uuid references auth.users(id) on delete set null,
  banned_at timestamptz not null default now(),
  expires_at timestamptz,
  lifted_at timestamptz,
  lifted_by uuid references auth.users(id) on delete set null,
  lift_reason text
);
create unique index if not exists user_bans_one_active_idx
  on public.user_bans(user_id) where lifted_at is null;
create index if not exists user_bans_user_idx on public.user_bans(user_id, banned_at desc);
alter table public.user_bans enable row level security;
revoke all on table public.user_bans from public, anon, authenticated;

create table if not exists public.moderation_audit_log (
  id uuid primary key default gen_random_uuid(),
  admin_id uuid references auth.users(id) on delete set null,
  action text not null,
  target_type text not null,
  target_id text,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists moderation_audit_log_created_idx
  on public.moderation_audit_log(created_at desc);
alter table public.moderation_audit_log enable row level security;
revoke all on table public.moderation_audit_log from public, anon, authenticated;

create table if not exists public.place_photo_suggestions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  content_id uuid not null references public.contents(id) on delete cascade,
  storage_path text not null unique check (char_length(storage_path) between 10 and 300),
  caption text check (caption is null or char_length(caption) <= 200),
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  reviewer_note text,
  reviewed_by uuid references auth.users(id) on delete set null,
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists place_photo_suggestions_status_idx
  on public.place_photo_suggestions(status, created_at desc);
create index if not exists place_photo_suggestions_user_idx
  on public.place_photo_suggestions(user_id, created_at desc);
alter table public.place_photo_suggestions enable row level security;
revoke all on table public.place_photo_suggestions from public, anon, authenticated;
grant select on table public.place_photo_suggestions to authenticated;
drop policy if exists "users read own photo suggestions" on public.place_photo_suggestions;
create policy "users read own photo suggestions"
on public.place_photo_suggestions for select
to authenticated
using (user_id = auth.uid());

-- ---------------------------------------------------------------------------
-- 2) Internal helpers (not callable from the client)
-- ---------------------------------------------------------------------------
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (select 1 from public.admin_users a where a.user_id = auth.uid());
$$;
revoke all on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;

-- A user can check their own ban; admins can check anyone's.
create or replace function public.is_banned(p_user uuid default null)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select case
    when coalesce(p_user, auth.uid()) = auth.uid()
      or exists (select 1 from public.admin_users a where a.user_id = auth.uid())
    then exists (
      select 1 from public.user_bans b
       where b.user_id = coalesce(p_user, auth.uid())
         and b.lifted_at is null
         and (b.expires_at is null or b.expires_at > now())
    )
    else false
  end;
$$;
revoke all on function public.is_banned(uuid) from public, anon;
grant execute on function public.is_banned(uuid) to authenticated;

create or replace function public._assert_admin()
returns void
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  if auth.uid() is null
     or not exists (select 1 from public.admin_users a where a.user_id = auth.uid()) then
    raise exception 'admin required' using errcode = '42501';
  end if;
end;
$$;
revoke all on function public._assert_admin() from public, anon, authenticated;

create or replace function public._display_name(p_user uuid)
returns text
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(
    (
      select coalesce(
        nullif(trim(pr.display_name), ''),
        nullif(trim(concat_ws(
          ' ',
          nullif(trim(u.raw_user_meta_data ->> 'first_name'), ''),
          nullif(trim(u.raw_user_meta_data ->> 'last_name'), '')
        )), ''),
        nullif(trim(u.raw_user_meta_data ->> 'display_name'), '')
      )
      from auth.users u
      left join public.profiles pr on pr.id = u.id
      where u.id = p_user
    ),
    'Edible kullanıcısı'
  );
$$;
revoke all on function public._display_name(uuid) from public, anon, authenticated;

create or replace function public._audit(
  p_action text,
  p_target_type text,
  p_target_id text,
  p_details jsonb default '{}'::jsonb
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.moderation_audit_log(admin_id, action, target_type, target_id, details)
  values (auth.uid(), p_action, p_target_type, p_target_id, coalesce(p_details, '{}'::jsonb));
end;
$$;
revoke all on function public._audit(text, text, text, jsonb) from public, anon, authenticated;

create or replace function public._notify(
  p_user uuid,
  p_title text,
  p_body text,
  p_data jsonb default '{}'::jsonb
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.app_notifications(user_id, type, title, body, data)
  values (p_user, 'moderation', p_title, p_body, coalesce(p_data, '{}'::jsonb));
exception when others then
  null; -- a failed notification must never block a moderation action
end;
$$;
revoke all on function public._notify(uuid, text, text, jsonb) from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- 3) Ban enforcement
-- ---------------------------------------------------------------------------
-- 3a) Community posts + images + storage uploads
drop policy if exists "users create own community posts" on public.community_posts;
create policy "users create own community posts"
on public.community_posts for insert
to authenticated
with check (auth.uid() = user_id and not public.is_banned(auth.uid()));

drop policy if exists "users add own community post images" on public.community_post_images;
create policy "users add own community post images"
on public.community_post_images for insert
to authenticated
with check (
  not public.is_banned(auth.uid())
  and exists (
    select 1 from public.community_posts p
    where p.id = post_id and p.user_id = auth.uid()
  )
);

drop policy if exists "users upload own community media" on storage.objects;
create policy "users upload own community media"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'edible-community'
  and (storage.foldername(name))[1] = auth.uid()::text
  and not public.is_banned(auth.uid())
);

-- Admins may remove any community media file.
drop policy if exists "admins delete community media" on storage.objects;
create policy "admins delete community media"
on storage.objects for delete
to authenticated
using (bucket_id = 'edible-community' and public.is_admin());

-- Place photo suggestions are uploaded to suggestions/<uid>/... inside the public
-- content bucket. They are not shown anywhere until an admin approves them
-- (approval inserts a content_images row; rejection deletes the file).
drop policy if exists "users upload place photo suggestions" on storage.objects;
create policy "users upload place photo suggestions"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'edible-content-images'
  and (storage.foldername(name))[1] = 'suggestions'
  and (storage.foldername(name))[2] = auth.uid()::text
  and not public.is_banned(auth.uid())
);

drop policy if exists "users delete own place photo suggestions" on storage.objects;
create policy "users delete own place photo suggestions"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'edible-content-images'
  and (storage.foldername(name))[1] = 'suggestions'
  and (storage.foldername(name))[2] = auth.uid()::text
);

drop policy if exists "admins delete content images" on storage.objects;
create policy "admins delete content images"
on storage.objects for delete
to authenticated
using (bucket_id = 'edible-content-images' and public.is_admin());

-- 3b) Direct messages (same function as 20260908 + ban check)
create or replace function public.send_direct_message(p_conversation_id uuid, p_body text)
returns uuid language plpgsql security definer set search_path = public
as $$
declare
  me uuid := auth.uid();
  mid uuid;
  other uuid;
begin
  if me is null then raise exception 'not authenticated'; end if;
  if public.is_banned(me) then raise exception 'account banned'; end if;
  if not exists(select 1 from public.direct_conversation_participants where conversation_id=p_conversation_id and user_id=me) then raise exception 'not a participant'; end if;
  select user_id into other from public.direct_conversation_participants where conversation_id=p_conversation_id and user_id<>me limit 1;
  if other is null or public.is_user_blocked(other) or exists(select 1 from public.blocked_users where blocker_id=other and blocked_id=me) then raise exception 'messaging blocked'; end if;
  insert into public.direct_messages(conversation_id,sender_id,body) values(p_conversation_id,me,trim(p_body)) returning id into mid;
  update public.direct_conversations set updated_at=now() where id=p_conversation_id;
  return mid;
end;
$$;

-- 3c) Place suggestions (same function as 20261017 + ban check)
create or replace function public.submit_place_suggestion(
  p_name text,
  p_city text,
  p_country text,
  p_category text,
  p_note text,
  p_website text
)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_me uuid := auth.uid();
  v_name text := trim(coalesce(p_name, ''));
  v_city text := trim(coalesce(p_city, ''));
  v_country text := trim(coalesce(p_country, ''));
  v_note text := nullif(trim(coalesce(p_note, '')), '');
  v_website text := nullif(trim(coalesce(p_website, '')), '');
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;

  if public.is_banned(v_me) then
    return 'banned';
  end if;

  if char_length(v_name) not between 2 and 120
     or char_length(v_city) not between 1 and 80
     or char_length(v_country) > 80
     or p_category is null
     or p_category not in ('place', 'food', 'drink', 'snack', 'culture', 'other')
     or (v_note is not null and char_length(v_note) > 500)
     or (v_website is not null and (char_length(v_website) > 300 or v_website !~* '^https://[^/]+' or v_website ~ '[[:space:]]'))
     or v_name ~ '[[:cntrl:]]' or v_city ~ '[[:cntrl:]]' or v_country ~ '[[:cntrl:]]'
     or coalesce(v_website, '') ~ '[[:cntrl:]]' then
    return 'invalid';
  end if;

  if (select count(*) from public.place_suggestions s
       where s.user_id = v_me
         and s.created_at >= date_trunc('day', now() at time zone 'utc') at time zone 'utc') >= 5
     or (select count(*) from public.place_suggestions s
          where s.user_id = v_me and s.status = 'pending') >= 20 then
    return 'rate_limited';
  end if;

  if exists (
    select 1 from public.place_suggestions s
     where s.user_id = v_me
       and s.status in ('pending', 'approved')
       and lower(s.name) = lower(v_name)
       and lower(s.city) = lower(v_city)
  ) then
    return 'duplicate';
  end if;

  insert into public.place_suggestions(user_id, name, city, country, category, note, website)
  values (v_me, v_name, v_city, v_country, p_category, v_note, v_website);
  return 'ok';
end;
$$;

-- ---------------------------------------------------------------------------
-- 4) User-facing RPCs
-- ---------------------------------------------------------------------------
create or replace function public.get_my_ban_status()
returns table (is_banned boolean, reason text, expires_at timestamptz)
language sql
stable
security definer
set search_path = public
as $$
  select true, b.reason, b.expires_at
    from public.user_bans b
   where b.user_id = auth.uid()
     and b.lifted_at is null
     and (b.expires_at is null or b.expires_at > now())
   order by b.banned_at desc
   limit 1;
$$;
revoke all on function public.get_my_ban_status() from public, anon;
grant execute on function public.get_my_ban_status() to authenticated;

-- Submit a photo for an existing place. The file must already be uploaded to
-- edible-content-images/suggestions/<uid>/<file>. Returns:
-- ok | invalid | banned | not_found | rate_limited
create or replace function public.submit_place_photo_suggestion(
  p_content_id uuid,
  p_storage_path text,
  p_caption text default null
)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_me uuid := auth.uid();
  v_path text := trim(coalesce(p_storage_path, ''));
  v_caption text := nullif(left(trim(coalesce(p_caption, '')), 200), '');
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;
  if public.is_banned(v_me) then
    return 'banned';
  end if;
  if p_content_id is null
     or v_path !~ ('^suggestions/' || v_me::text || '/[A-Za-z0-9._-]{1,120}$') then
    return 'invalid';
  end if;
  if not exists (select 1 from public.contents c where c.id = p_content_id and c.status = 'published') then
    return 'not_found';
  end if;
  if not exists (
    select 1 from storage.objects o
     where o.bucket_id = 'edible-content-images' and o.name = v_path
  ) then
    return 'invalid';
  end if;
  if (select count(*) from public.place_photo_suggestions s
       where s.user_id = v_me
         and s.created_at >= date_trunc('day', now() at time zone 'utc') at time zone 'utc') >= 5
     or (select count(*) from public.place_photo_suggestions s
          where s.user_id = v_me and s.status = 'pending') >= 15 then
    return 'rate_limited';
  end if;

  insert into public.place_photo_suggestions(user_id, content_id, storage_path, caption)
  values (v_me, p_content_id, v_path, v_caption)
  on conflict (storage_path) do nothing;
  return 'ok';
end;
$$;
revoke all on function public.submit_place_photo_suggestion(uuid, text, text) from public, anon;
grant execute on function public.submit_place_photo_suggestion(uuid, text, text) to authenticated;

-- ---------------------------------------------------------------------------
-- 5) Admin RPCs
-- ---------------------------------------------------------------------------
create or replace function public.admin_get_dashboard_counts()
returns jsonb
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return jsonb_build_object(
    'user_reports', (select count(*) from public.user_reports r where r.status in ('open', 'reviewing')),
    'post_reports', (select count(distinct r.post_id) from public.community_post_reports r where r.status in ('open', 'reviewing')),
    'content_reports', (select count(*) from public.content_reports r where r.status in ('open', 'reviewing')),
    'place_suggestions', (select count(*) from public.place_suggestions s where s.status = 'pending'),
    'photo_suggestions', (select count(*) from public.place_photo_suggestions s where s.status = 'pending'),
    'active_bans', (select count(*) from public.user_bans b where b.lifted_at is null and (b.expires_at is null or b.expires_at > now()))
  );
end;
$$;

-- ---- user reports ---------------------------------------------------------
create or replace function public.admin_list_user_reports(
  p_status text default 'open',
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  id uuid,
  reporter_id uuid,
  reporter_name text,
  reported_user_id uuid,
  reported_name text,
  reported_email text,
  reported_avatar_url text,
  reason text,
  details text,
  status text,
  created_at timestamptz,
  reported_is_banned boolean,
  reported_total_reports bigint
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    r.id,
    r.reporter_id,
    public._display_name(r.reporter_id),
    r.reported_user_id,
    public._display_name(r.reported_user_id),
    (select u.email::text from auth.users u where u.id = r.reported_user_id),
    (select pr.avatar_url from public.profiles pr where pr.id = r.reported_user_id),
    r.reason,
    r.details,
    r.status,
    r.created_at,
    public.is_banned(r.reported_user_id),
    (select count(*) from public.user_reports x where x.reported_user_id = r.reported_user_id)
  from public.user_reports r
  where p_status = 'all'
     or (p_status = 'open' and r.status in ('open', 'reviewing'))
     or r.status = p_status
  order by r.created_at desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

create or replace function public.admin_resolve_user_report(
  p_report_id uuid,
  p_status text,
  p_note text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_reported uuid;
begin
  perform public._assert_admin();
  if p_status not in ('resolved', 'dismissed') then
    raise exception 'invalid status';
  end if;
  update public.user_reports r
     set status = p_status,
         resolved_at = now(),
         resolved_by = auth.uid(),
         resolution_note = nullif(left(trim(coalesce(p_note, '')), 500), '')
   where r.id = p_report_id
   returning r.reported_user_id into v_reported;
  if v_reported is null then
    raise exception 'report not found';
  end if;
  perform public._audit('user_report_' || p_status, 'user_report', p_report_id::text,
    jsonb_build_object('reported_user_id', v_reported, 'note', p_note));
end;
$$;

-- ---- bans -----------------------------------------------------------------
create or replace function public.admin_ban_user(
  p_user_id uuid,
  p_reason text,
  p_duration_days integer default null,
  p_hide_posts boolean default true
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_reason text := trim(coalesce(p_reason, ''));
  v_ban uuid;
  v_expires timestamptz;
begin
  perform public._assert_admin();
  if char_length(v_reason) not between 3 and 500 then
    raise exception 'invalid reason';
  end if;
  if p_duration_days is not null and p_duration_days not between 1 and 3650 then
    raise exception 'invalid duration';
  end if;
  if p_user_id = auth.uid() then
    raise exception 'cannot ban yourself';
  end if;
  if exists (select 1 from public.admin_users a where a.user_id = p_user_id) then
    raise exception 'cannot ban an admin';
  end if;
  if not exists (select 1 from auth.users u where u.id = p_user_id) then
    raise exception 'user not found';
  end if;

  v_expires := case when p_duration_days is null then null
                    else now() + make_interval(days => p_duration_days) end;

  update public.user_bans b
     set lifted_at = now(), lifted_by = auth.uid(), lift_reason = 'replaced by a new ban'
   where b.user_id = p_user_id and b.lifted_at is null;

  insert into public.user_bans(user_id, reason, banned_by, expires_at)
  values (p_user_id, v_reason, auth.uid(), v_expires)
  returning id into v_ban;

  if coalesce(p_hide_posts, true) then
    update public.community_posts p
       set is_hidden = true, hidden_reason = 'banned user'
     where p.user_id = p_user_id and p.is_hidden = false;
  end if;

  -- every still-open report against this user is now handled
  update public.user_reports r
     set status = 'resolved', resolved_at = now(), resolved_by = auth.uid(),
         resolution_note = 'user banned'
   where r.reported_user_id = p_user_id and r.status in ('open', 'reviewing');

  perform public._notify(
    p_user_id,
    'Hesabınız kısıtlandı',
    'Sebep: ' || v_reason ||
      case when v_expires is null then ' (kalıcı)'
           else ' (bitiş: ' || to_char(v_expires at time zone 'utc', 'YYYY-MM-DD') || ')' end,
    jsonb_build_object('kind', 'ban')
  );
  perform public._audit('ban_user', 'user', p_user_id::text,
    jsonb_build_object('reason', v_reason, 'duration_days', p_duration_days,
                       'hide_posts', coalesce(p_hide_posts, true)));
  return v_ban;
end;
$$;

create or replace function public.admin_unban_user(
  p_user_id uuid,
  p_reason text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  update public.user_bans b
     set lifted_at = now(), lifted_by = auth.uid(),
         lift_reason = nullif(left(trim(coalesce(p_reason, '')), 500), '')
   where b.user_id = p_user_id and b.lifted_at is null;

  -- bring back posts that were hidden only because of the ban
  update public.community_posts p
     set is_hidden = false, hidden_reason = null
   where p.user_id = p_user_id and p.hidden_reason = 'banned user';

  perform public._notify(p_user_id, 'Kısıtlamanız kaldırıldı',
    'Hesabınız tekrar tam olarak kullanılabilir.', jsonb_build_object('kind', 'unban'));
  perform public._audit('unban_user', 'user', p_user_id::text,
    jsonb_build_object('reason', p_reason));
end;
$$;

create or replace function public.admin_list_bans(
  p_active_only boolean default true,
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  id uuid,
  user_id uuid,
  user_name text,
  email text,
  reason text,
  banned_at timestamptz,
  expires_at timestamptz,
  lifted_at timestamptz,
  banned_by_name text,
  is_active boolean
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    b.id,
    b.user_id,
    public._display_name(b.user_id),
    (select u.email::text from auth.users u where u.id = b.user_id),
    b.reason,
    b.banned_at,
    b.expires_at,
    b.lifted_at,
    public._display_name(b.banned_by),
    (b.lifted_at is null and (b.expires_at is null or b.expires_at > now()))
  from public.user_bans b
  where not coalesce(p_active_only, true)
     or (b.lifted_at is null and (b.expires_at is null or b.expires_at > now()))
  order by b.banned_at desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

-- Find a user by name or e-mail (to ban without waiting for a report).
create or replace function public.admin_search_users(p_query text)
returns table (
  user_id uuid,
  user_name text,
  email text,
  avatar_url text,
  is_banned boolean
)
language plpgsql
stable
security definer
set search_path = public
as $$
declare
  v_q text := trim(coalesce(p_query, ''));
begin
  perform public._assert_admin();
  if char_length(v_q) < 3 then
    return;
  end if;
  return query
  select
    u.id,
    public._display_name(u.id),
    u.email::text,
    pr.avatar_url,
    public.is_banned(u.id)
  from auth.users u
  left join public.profiles pr on pr.id = u.id
  where u.email ilike '%' || v_q || '%'
     or pr.display_name ilike '%' || v_q || '%'
     or (u.raw_user_meta_data ->> 'first_name') ilike '%' || v_q || '%'
     or (u.raw_user_meta_data ->> 'last_name') ilike '%' || v_q || '%'
  order by u.created_at desc
  limit 20;
end;
$$;

-- ---- community post reports ----------------------------------------------
create or replace function public.admin_list_post_reports(
  p_status text default 'open',
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  post_id uuid,
  owner_id uuid,
  owner_name text,
  caption text,
  image_ids uuid[],
  image_paths text[],
  is_hidden boolean,
  report_count bigint,
  reasons text[],
  details text[],
  last_reported_at timestamptz,
  owner_is_banned boolean,
  created_at timestamptz
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    p.id,
    p.user_id,
    public._display_name(p.user_id),
    p.caption,
    coalesce((select array_agg(i.id order by i.sort_order)
                from public.community_post_images i where i.post_id = p.id), '{}'::uuid[]),
    coalesce((select array_agg(i.storage_path order by i.sort_order)
                from public.community_post_images i where i.post_id = p.id), '{}'::text[]),
    p.is_hidden,
    count(r.id),
    array_agg(distinct r.reason),
    coalesce(array_remove(array_agg(distinct r.details), null), '{}'::text[]),
    max(r.created_at),
    public.is_banned(p.user_id),
    p.created_at
  from public.community_post_reports r
  join public.community_posts p on p.id = r.post_id
  where p_status = 'all'
     or (p_status = 'open' and r.status in ('open', 'reviewing'))
     or r.status = p_status
  group by p.id
  order by max(r.created_at) desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

-- p_action: 'dismiss' (reports are unfounded; restores an auto-hidden post)
--           'hide'    (keep the post hidden, reports resolved)
create or replace function public.admin_resolve_post_reports(
  p_post_id uuid,
  p_action text,
  p_note text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_note text := nullif(left(trim(coalesce(p_note, '')), 500), '');
begin
  perform public._assert_admin();
  if p_action not in ('dismiss', 'hide') then
    raise exception 'invalid action';
  end if;
  if not exists (select 1 from public.community_posts p where p.id = p_post_id) then
    raise exception 'post not found';
  end if;

  if p_action = 'dismiss' then
    update public.community_posts p
       set is_hidden = false, hidden_reason = null
     where p.id = p_post_id and p.hidden_reason like 'auto:%';
    update public.community_post_reports r
       set status = 'dismissed', resolved_at = now(), resolved_by = auth.uid(), resolution_note = v_note
     where r.post_id = p_post_id and r.status in ('open', 'reviewing');
  else
    update public.community_posts p
       set is_hidden = true, hidden_reason = 'admin: ' || coalesce(v_note, 'reported content')
     where p.id = p_post_id;
    update public.community_post_reports r
       set status = 'resolved', resolved_at = now(), resolved_by = auth.uid(), resolution_note = v_note
     where r.post_id = p_post_id and r.status in ('open', 'reviewing');
  end if;

  perform public._audit('post_reports_' || p_action, 'post', p_post_id::text,
    jsonb_build_object('note', v_note));
end;
$$;

-- Deletes the post (images cascade) and returns the storage paths. The app must
-- then remove those files from the edible-community bucket.
create or replace function public.admin_delete_post(
  p_post_id uuid,
  p_reason text default null
)
returns text[]
language plpgsql
security definer
set search_path = public
as $$
declare
  v_owner uuid;
  v_caption text;
  v_paths text[];
  v_reports bigint;
  v_reason text := nullif(left(trim(coalesce(p_reason, '')), 500), '');
begin
  perform public._assert_admin();
  select p.user_id, p.caption into v_owner, v_caption
    from public.community_posts p where p.id = p_post_id;
  if v_owner is null then
    raise exception 'post not found';
  end if;

  select coalesce(array_agg(i.storage_path), '{}'::text[]) into v_paths
    from public.community_post_images i where i.post_id = p_post_id;
  select count(*) into v_reports
    from public.community_post_reports r where r.post_id = p_post_id;

  perform public._audit('delete_post', 'post', p_post_id::text,
    jsonb_build_object('owner_id', v_owner, 'caption', left(coalesce(v_caption, ''), 200),
                       'image_count', coalesce(array_length(v_paths, 1), 0),
                       'report_count', v_reports, 'reason', v_reason));

  delete from public.community_posts p where p.id = p_post_id;

  perform public._notify(v_owner, 'Gönderiniz kaldırıldı',
    coalesce('Sebep: ' || v_reason, 'Topluluk kurallarına aykırı bulundu.'),
    jsonb_build_object('kind', 'post_removed'));
  return v_paths;
end;
$$;

-- Removes a single image of a post and returns its storage path. If it was the
-- last image, the post is hidden. The app must delete the file from storage.
create or replace function public.admin_delete_post_image(
  p_image_id uuid,
  p_reason text default null
)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_post uuid;
  v_path text;
  v_owner uuid;
  v_reason text := nullif(left(trim(coalesce(p_reason, '')), 500), '');
begin
  perform public._assert_admin();
  select i.post_id, i.storage_path into v_post, v_path
    from public.community_post_images i where i.id = p_image_id;
  if v_post is null then
    raise exception 'image not found';
  end if;
  select p.user_id into v_owner from public.community_posts p where p.id = v_post;

  delete from public.community_post_images i where i.id = p_image_id;

  if not exists (select 1 from public.community_post_images i where i.post_id = v_post) then
    update public.community_posts p
       set is_hidden = true, hidden_reason = 'admin: all images removed'
     where p.id = v_post;
  end if;

  perform public._audit('delete_post_image', 'post_image', p_image_id::text,
    jsonb_build_object('post_id', v_post, 'owner_id', v_owner, 'path', v_path, 'reason', v_reason));
  if v_owner is not null then
    perform public._notify(v_owner, 'Görseliniz kaldırıldı',
      coalesce('Sebep: ' || v_reason, 'Topluluk kurallarına aykırı bulundu.'),
      jsonb_build_object('kind', 'image_removed'));
  end if;
  return v_path;
end;
$$;

-- Browse every community image (newest first), optionally for one user.
create or replace function public.admin_list_images(
  p_limit integer default 40,
  p_offset integer default 0,
  p_user_id uuid default null,
  p_only_hidden boolean default false
)
returns table (
  image_id uuid,
  post_id uuid,
  storage_path text,
  owner_id uuid,
  owner_name text,
  caption text,
  is_hidden boolean,
  created_at timestamptz,
  report_count bigint
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    i.id,
    p.id,
    i.storage_path,
    p.user_id,
    public._display_name(p.user_id),
    p.caption,
    p.is_hidden,
    i.created_at,
    (select count(*) from public.community_post_reports r where r.post_id = p.id)
  from public.community_post_images i
  join public.community_posts p on p.id = i.post_id
  where (p_user_id is null or p.user_id = p_user_id)
    and (not coalesce(p_only_hidden, false) or p.is_hidden)
  order by i.created_at desc
  limit greatest(1, least(coalesce(p_limit, 40), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

-- ---- place suggestions ----------------------------------------------------
create or replace function public.admin_list_place_suggestions(
  p_status text default 'pending',
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  id uuid,
  user_id uuid,
  user_name text,
  name text,
  city text,
  country text,
  category text,
  note text,
  website text,
  status text,
  reviewer_note text,
  created_at timestamptz,
  reviewed_at timestamptz
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    s.id, s.user_id, public._display_name(s.user_id), s.name, s.city, s.country,
    s.category, s.note, s.website, s.status, s.reviewer_note, s.created_at, s.reviewed_at
  from public.place_suggestions s
  where p_status = 'all' or s.status = p_status
  order by s.created_at desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

create or replace function public.admin_review_place_suggestion(
  p_id uuid,
  p_status text,
  p_note text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid;
  v_name text;
  v_note text := nullif(left(trim(coalesce(p_note, '')), 500), '');
begin
  perform public._assert_admin();
  if p_status not in ('approved', 'rejected', 'published') then
    raise exception 'invalid status';
  end if;
  update public.place_suggestions s
     set status = p_status, reviewer_note = v_note,
         reviewed_at = now(), reviewed_by = auth.uid()
   where s.id = p_id
   returning s.user_id, s.name into v_user, v_name;
  if v_user is null then
    raise exception 'suggestion not found';
  end if;

  perform public._notify(
    v_user,
    case p_status when 'rejected' then 'Mekan öneriniz reddedildi'
                  when 'published' then 'Mekan öneriniz yayınlandı'
                  else 'Mekan öneriniz onaylandı' end,
    v_name || coalesce(' — ' || v_note, ''),
    jsonb_build_object('kind', 'place_suggestion', 'status', p_status));
  perform public._audit('place_suggestion_' || p_status, 'place_suggestion', p_id::text,
    jsonb_build_object('name', v_name, 'note', v_note));
end;
$$;

-- ---- place photo suggestions ---------------------------------------------
create or replace function public.admin_list_photo_suggestions(
  p_status text default 'pending',
  p_limit integer default 40,
  p_offset integer default 0
)
returns table (
  id uuid,
  user_id uuid,
  user_name text,
  content_id uuid,
  content_title text,
  city_name text,
  storage_path text,
  caption text,
  status text,
  reviewer_note text,
  created_at timestamptz
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    s.id,
    s.user_id,
    public._display_name(s.user_id),
    s.content_id,
    coalesce((select t.title from public.content_translations t
               where t.content_id = s.content_id order by t.title limit 1), ''),
    coalesce(ci.default_name, ''),
    s.storage_path,
    s.caption,
    s.status,
    s.reviewer_note,
    s.created_at
  from public.place_photo_suggestions s
  join public.contents c on c.id = s.content_id
  left join public.cities ci on ci.id = c.city_id
  where p_status = 'all' or s.status = p_status
  order by s.created_at desc
  limit greatest(1, least(coalesce(p_limit, 40), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

-- Approve: the photo is added to the place gallery (content_images).
-- Reject: returns the storage path so the app can delete the file; null otherwise.
create or replace function public.admin_review_photo_suggestion(
  p_id uuid,
  p_approve boolean,
  p_note text default null
)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_s public.place_photo_suggestions%rowtype;
  v_note text := nullif(left(trim(coalesce(p_note, '')), 500), '');
  v_next integer;
begin
  perform public._assert_admin();
  select * into v_s from public.place_photo_suggestions s
   where s.id = p_id and s.status = 'pending'
   for update;
  if v_s.id is null then
    raise exception 'suggestion not found or already reviewed';
  end if;

  if coalesce(p_approve, false) then
    select coalesce(max(img.sort_order), -1) + 1 into v_next
      from public.content_images img where img.content_id = v_s.content_id;
    insert into public.content_images(content_id, storage_path, alt_text, sort_order)
    values (v_s.content_id, v_s.storage_path, nullif(left(coalesce(v_s.caption, ''), 200), ''), v_next)
    on conflict (content_id, storage_path) do nothing;
    update public.place_photo_suggestions s
       set status = 'approved', reviewer_note = v_note,
           reviewed_by = auth.uid(), reviewed_at = now()
     where s.id = p_id;
    perform public._notify(v_s.user_id, 'Fotoğraf öneriniz onaylandı',
      'Fotoğrafınız mekan galerisine eklendi. Teşekkürler!',
      jsonb_build_object('kind', 'photo_suggestion', 'status', 'approved'));
    perform public._audit('photo_suggestion_approved', 'photo_suggestion', p_id::text,
      jsonb_build_object('content_id', v_s.content_id, 'user_id', v_s.user_id, 'note', v_note));
    return null;
  end if;

  update public.place_photo_suggestions s
     set status = 'rejected', reviewer_note = v_note,
         reviewed_by = auth.uid(), reviewed_at = now()
   where s.id = p_id;
  perform public._notify(v_s.user_id, 'Fotoğraf öneriniz reddedildi',
    coalesce(v_note, 'Fotoğraf yayın kriterlerine uymuyor.'),
    jsonb_build_object('kind', 'photo_suggestion', 'status', 'rejected'));
  perform public._audit('photo_suggestion_rejected', 'photo_suggestion', p_id::text,
    jsonb_build_object('content_id', v_s.content_id, 'user_id', v_s.user_id, 'note', v_note));
  return v_s.storage_path;
end;
$$;

-- ---- content (listing) reports -------------------------------------------
create or replace function public.admin_list_content_reports(
  p_status text default 'open',
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  id uuid,
  user_id uuid,
  user_name text,
  content_id text,
  content_title text,
  reason text,
  details text,
  status text,
  created_at timestamptz
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select
    r.id, r.user_id, public._display_name(r.user_id), r.content_id, r.content_title,
    r.reason, r.details, r.status, r.created_at
  from public.content_reports r
  where p_status = 'all'
     or (p_status = 'open' and r.status in ('open', 'reviewing'))
     or r.status = p_status
  order by r.created_at desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

create or replace function public.admin_resolve_content_report(
  p_id uuid,
  p_status text,
  p_note text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_title text;
  v_found boolean;
begin
  perform public._assert_admin();
  if p_status not in ('resolved', 'dismissed') then
    raise exception 'invalid status';
  end if;
  update public.content_reports r
     set status = p_status, resolved_at = now(), resolved_by = auth.uid(),
         resolution_note = nullif(left(trim(coalesce(p_note, '')), 500), '')
   where r.id = p_id
   returning r.content_title, true into v_title, v_found;
  if v_found is distinct from true then
    raise exception 'report not found';
  end if;
  perform public._audit('content_report_' || p_status, 'content_report', p_id::text,
    jsonb_build_object('content_title', v_title, 'note', p_note));
end;
$$;

-- ---- audit log ------------------------------------------------------------
create or replace function public.admin_list_audit_log(
  p_limit integer default 50,
  p_offset integer default 0
)
returns table (
  id uuid,
  admin_id uuid,
  admin_name text,
  action text,
  target_type text,
  target_id text,
  details jsonb,
  created_at timestamptz
)
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  perform public._assert_admin();
  return query
  select l.id, l.admin_id, public._display_name(l.admin_id), l.action,
         l.target_type, l.target_id, l.details, l.created_at
  from public.moderation_audit_log l
  order by l.created_at desc
  limit greatest(1, least(coalesce(p_limit, 50), 100))
  offset greatest(coalesce(p_offset, 0), 0);
end;
$$;

-- ---------------------------------------------------------------------------
-- 6) Grants: admin RPCs are callable by signed-in users, but every one of them
--    raises 'admin required' unless the caller is in admin_users.
-- ---------------------------------------------------------------------------
do $$
declare
  fn text;
begin
  foreach fn in array array[
    'admin_get_dashboard_counts()',
    'admin_list_user_reports(text, integer, integer)',
    'admin_resolve_user_report(uuid, text, text)',
    'admin_ban_user(uuid, text, integer, boolean)',
    'admin_unban_user(uuid, text)',
    'admin_list_bans(boolean, integer, integer)',
    'admin_search_users(text)',
    'admin_list_post_reports(text, integer, integer)',
    'admin_resolve_post_reports(uuid, text, text)',
    'admin_delete_post(uuid, text)',
    'admin_delete_post_image(uuid, text)',
    'admin_list_images(integer, integer, uuid, boolean)',
    'admin_list_place_suggestions(text, integer, integer)',
    'admin_review_place_suggestion(uuid, text, text)',
    'admin_list_photo_suggestions(text, integer, integer)',
    'admin_review_photo_suggestion(uuid, boolean, text)',
    'admin_list_content_reports(text, integer, integer)',
    'admin_resolve_content_report(uuid, text, text)',
    'admin_list_audit_log(integer, integer)'
  ]
  loop
    execute format('revoke all on function public.%s from public, anon', fn);
    execute format('grant execute on function public.%s to authenticated', fn);
  end loop;
end;
$$;
