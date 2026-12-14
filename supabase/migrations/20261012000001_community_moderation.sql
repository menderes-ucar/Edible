-- Edible: community moderation (report / hide / block-aware feed).
--
-- Re-uses the existing messaging safety primitives:
--   public.blocked_users, public.set_user_block(uuid, boolean)
-- and adds post-level reporting. App Store Guideline 1.2 / Google Play UGC
-- policy require: report mechanism, block mechanism, and a way to act on reports.
--
-- Operator workflow (Supabase dashboard / SQL editor):
--   select * from public.community_post_reports where status = 'open' order by created_at;
--   -- remove a post:     delete from public.community_posts where id = '<post_id>';
--   -- restore a post:    update public.community_posts set is_hidden = false, hidden_reason = null where id = '<post_id>';
--   -- close a report:    update public.community_post_reports set status = 'resolved', resolved_at = now() where id = '<report_id>';

-- ---------------------------------------------------------------------------
-- 1) Post visibility flag
-- ---------------------------------------------------------------------------
alter table public.community_posts
  add column if not exists is_hidden boolean not null default false,
  add column if not exists hidden_reason text;

create index if not exists community_posts_visible_created_idx
  on public.community_posts(created_at desc)
  where is_hidden = false;

-- ---------------------------------------------------------------------------
-- 2) Reports
-- ---------------------------------------------------------------------------
create table if not exists public.community_post_reports (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.community_posts(id) on delete cascade,
  reporter_id uuid not null references auth.users(id) on delete cascade,
  reason text not null check (char_length(trim(reason)) between 2 and 120),
  details text check (details is null or char_length(details) <= 1000),
  status text not null default 'open'
    check (status in ('open', 'reviewing', 'resolved', 'dismissed')),
  created_at timestamptz not null default now(),
  resolved_at timestamptz,
  unique (post_id, reporter_id)
);

create index if not exists community_post_reports_status_idx
  on public.community_post_reports(status, created_at desc);
create index if not exists community_post_reports_post_idx
  on public.community_post_reports(post_id);
create index if not exists community_post_reports_reporter_idx
  on public.community_post_reports(reporter_id);

alter table public.community_post_reports enable row level security;

-- Clients never touch this table directly. All access goes through the RPC below.
revoke all on table public.community_post_reports from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- 3) Report RPC (auto-hides a post after 3 distinct reporters)
-- ---------------------------------------------------------------------------
create or replace function public.report_community_post(
  p_post_id uuid,
  p_reason text,
  p_details text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_me uuid := auth.uid();
  v_owner uuid;
  v_distinct integer;
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;

  if p_reason is null or char_length(trim(p_reason)) < 2 or char_length(trim(p_reason)) > 120 then
    raise exception 'invalid reason';
  end if;

  select user_id into v_owner from public.community_posts where id = p_post_id;
  if v_owner is null then
    raise exception 'post not found';
  end if;
  if v_owner = v_me then
    raise exception 'cannot report own post';
  end if;

  insert into public.community_post_reports(post_id, reporter_id, reason, details)
  values (p_post_id, v_me, trim(p_reason), nullif(left(trim(coalesce(p_details, '')), 1000), ''))
  on conflict (post_id, reporter_id) do nothing;

  select count(distinct reporter_id) into v_distinct
  from public.community_post_reports
  where post_id = p_post_id;

  if v_distinct >= 3 then
    update public.community_posts
       set is_hidden = true,
           hidden_reason = coalesce(hidden_reason, 'auto: multiple reports')
     where id = p_post_id and is_hidden = false;
  end if;
end;
$$;

revoke all on function public.report_community_post(uuid, text, text) from public, anon;
grant execute on function public.report_community_post(uuid, text, text) to authenticated;

-- ---------------------------------------------------------------------------
-- 4) Direct table reads must not leak hidden posts
-- ---------------------------------------------------------------------------
drop policy if exists "public read community posts" on public.community_posts;
create policy "public read community posts"
on public.community_posts for select
to anon, authenticated
using (is_hidden = false or user_id = auth.uid());

-- ---------------------------------------------------------------------------
-- 5) Feed: hide reported / hidden posts and anything involving blocked users
-- ---------------------------------------------------------------------------
create or replace function public.get_community_feed(
  p_limit integer default 30,
  p_offset integer default 0
)
returns table (
  id uuid,
  user_id uuid,
  display_name text,
  avatar_url text,
  caption text,
  latitude double precision,
  longitude double precision,
  location_name text,
  created_at timestamptz,
  image_urls text[],
  like_count bigint,
  dislike_count bigint
)
language sql
stable
security definer
set search_path = public
as $$
  select
    p.id,
    p.user_id,
    coalesce(
      nullif(trim(pr.display_name), ''),
      nullif(trim(concat_ws(
        ' ',
        nullif(trim(u.raw_user_meta_data ->> 'first_name'), ''),
        nullif(trim(u.raw_user_meta_data ->> 'last_name'), '')
      )), ''),
      nullif(trim(u.raw_user_meta_data ->> 'display_name'), ''),
      'Edible kullanıcısı'
    ) as display_name,
    pr.avatar_url,
    p.caption,
    p.latitude,
    p.longitude,
    p.location_name,
    p.created_at,
    coalesce(
      array_agg(
        'https://lylliolgjxmbpawkriww.supabase.co/storage/v1/object/public/edible-community/' || i.storage_path
        order by i.sort_order
      ) filter (where i.id is not null),
      '{}'::text[]
    ) as image_urls,
    count(distinct r.user_id) filter (where r.reaction = 'like') as like_count,
    count(distinct r.user_id) filter (where r.reaction = 'dislike') as dislike_count
  from public.community_posts p
  left join public.profiles pr on pr.id = p.user_id
  left join auth.users u on u.id = p.user_id
  left join public.community_post_images i on i.post_id = p.id
  left join public.community_post_reactions r on r.post_id = p.id
  where (p.is_hidden = false or p.user_id = auth.uid())
    and (
      auth.uid() is null
      or (
        not exists (
          select 1 from public.blocked_users b
          where (b.blocker_id = auth.uid() and b.blocked_id = p.user_id)
             or (b.blocker_id = p.user_id and b.blocked_id = auth.uid())
        )
        and not exists (
          select 1 from public.community_post_reports cr
          where cr.post_id = p.id and cr.reporter_id = auth.uid()
        )
      )
    )
  group by p.id, pr.display_name, pr.avatar_url, u.raw_user_meta_data
  order by p.created_at desc
  limit greatest(1, least(coalesce(p_limit, 30), 100))
  offset greatest(coalesce(p_offset, 0), 0);
$$;

grant execute on function public.get_community_feed(integer, integer) to anon, authenticated;
