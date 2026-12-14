-- Edible: place suggestions (pre-moderated) and "report a problem with this listing".
--
-- Nothing a user submits is ever published automatically:
--   * place_suggestions start as 'pending'; only an operator (Supabase dashboard,
--     service role) can approve / reject / publish them.
--   * content_reports give business owners and visitors a documented way to ask for
--     a correction or removal (notice-and-action).
-- Clients cannot insert into these tables directly; they call the RPCs below, which
-- validate input and rate-limit. Operator queries are listed at the bottom.

create table if not exists public.place_suggestions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 2 and 120),
  city text not null check (char_length(city) between 1 and 80),
  country text not null default '' check (char_length(country) <= 80),
  category text not null check (category in ('place', 'food', 'drink', 'snack', 'culture', 'other')),
  note text check (note is null or char_length(note) <= 500),
  website text check (website is null or (char_length(website) <= 300 and website ~* '^https://[^/]+' and website !~ '[[:space:]]')),
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected', 'published')),
  reviewer_note text,
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);
create index if not exists place_suggestions_status_idx on public.place_suggestions(status, created_at desc);
create index if not exists place_suggestions_user_idx on public.place_suggestions(user_id, created_at desc);

alter table public.place_suggestions enable row level security;
revoke all on table public.place_suggestions from public, anon, authenticated;
grant select on table public.place_suggestions to authenticated;
drop policy if exists "users read own suggestions" on public.place_suggestions;
create policy "users read own suggestions"
on public.place_suggestions for select
to authenticated
using (user_id = auth.uid());

create table if not exists public.content_reports (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  content_id text not null check (char_length(content_id) between 1 and 120),
  content_title text check (content_title is null or char_length(content_title) <= 160),
  reason text not null check (reason in ('wrong_info', 'closed', 'owner_request', 'inappropriate', 'other')),
  details text check (details is null or char_length(details) <= 1000),
  status text not null default 'open' check (status in ('open', 'reviewing', 'resolved', 'dismissed')),
  created_at timestamptz not null default now(),
  resolved_at timestamptz,
  unique (user_id, content_id, reason)
);
create index if not exists content_reports_status_idx on public.content_reports(status, created_at desc);
alter table public.content_reports enable row level security;
revoke all on table public.content_reports from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Submit a suggestion. Returns: ok | invalid | duplicate | rate_limited
-- ---------------------------------------------------------------------------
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
-- Report a problem with a listing. Returns: ok | invalid | rate_limited
-- Reporting the same listing for the same reason twice is accepted silently.
-- ---------------------------------------------------------------------------
create or replace function public.report_content_issue(
  p_content_id text,
  p_content_title text,
  p_reason text,
  p_details text
)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_me uuid := auth.uid();
  v_id text := trim(coalesce(p_content_id, ''));
  v_title text := nullif(left(trim(coalesce(p_content_title, '')), 160), '');
  v_details text := nullif(left(trim(coalesce(p_details, '')), 1000), '');
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;

  if char_length(v_id) not between 1 and 120
     or p_reason is null
     or p_reason not in ('wrong_info', 'closed', 'owner_request', 'inappropriate', 'other') then
    return 'invalid';
  end if;

  if (select count(*) from public.content_reports r
       where r.user_id = v_me
         and r.created_at >= date_trunc('day', now() at time zone 'utc') at time zone 'utc') >= 10 then
    return 'rate_limited';
  end if;

  insert into public.content_reports(user_id, content_id, content_title, reason, details)
  values (v_me, v_id, v_title, p_reason, v_details)
  on conflict (user_id, content_id, reason) do nothing;
  return 'ok';
end;
$$;

revoke all on function public.submit_place_suggestion(text, text, text, text, text, text) from public, anon;
revoke all on function public.report_content_issue(text, text, text, text) from public, anon;
grant execute on function public.submit_place_suggestion(text, text, text, text, text, text) to authenticated;
grant execute on function public.report_content_issue(text, text, text, text) to authenticated;

-- ---------------------------------------------------------------------------
-- Operator cheat sheet (run in the Supabase SQL editor)
--   select * from place_suggestions where status = 'pending' order by created_at;
--   update place_suggestions set status = 'approved',  reviewed_at = now() where id = '<id>';
--   update place_suggestions set status = 'rejected',  reviewed_at = now(), reviewer_note = '<why>' where id = '<id>';
--   update place_suggestions set status = 'published', reviewed_at = now() where id = '<id>';  -- after you added it to your catalog
--   select * from content_reports where status = 'open' order by created_at;
--   update content_reports set status = 'resolved', resolved_at = now() where id = '<id>';
-- ---------------------------------------------------------------------------
