-- Edible: who should receive a smart push today?
--
-- Two campaigns, both computed on the server (service role only):
--   year_in_travel  users with at least one trip in the current year (sent once per year)
--   weekly_streak   users who kept a weekly-goal streak up to LAST week but have
--                   not reached this week's goal yet ("one more and you keep it")
--
-- Guard rails built into the query:
--   * only users with at least one ENABLED device token
--   * never the same campaign twice (dedupe key on app_notifications)
--   * at most one smart push per user per 48 hours across both campaigns
--
-- Weeks are Monday-Sunday in UTC. The app shows local-time weeks, so around the
-- week boundary a user may see a different day than the server; acceptable for a
-- nudge. A week counts when >= p_goal distinct discoveries were FIRST marked
-- visited/tried in it (same rule as the in-app weekly goal card).

create or replace function public.smart_push_targets(
  p_campaign text,
  p_now timestamptz default now(),
  p_goal integer default 3
)
returns table (
  user_id uuid,
  language_code text,
  campaign_year integer,
  week_start date,
  streak_weeks integer,
  done integer
)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_year integer := extract(year from (p_now at time zone 'UTC'))::integer;
  v_this_week date := date_trunc('week', (p_now at time zone 'UTC'))::date;
  v_goal integer := greatest(coalesce(p_goal, 3), 1);
begin
  if p_campaign = 'year_in_travel' then
    return query
    select
      t.uid,
      t.lang,
      v_year,
      null::date,
      0,
      0
    from (
      select
        tv.user_id as uid,
        (
          select d.language_code
            from public.device_push_tokens d
           where d.user_id = tv.user_id and d.enabled
           order by d.last_seen_at desc
           limit 1
        ) as lang
      from public.travel_visits tv
      where tv.visit_day >= make_date(v_year, 1, 1)
        and tv.visit_day <= make_date(v_year, 12, 31)
      group by tv.user_id
    ) t
    where t.lang is not null
      and not exists (
        select 1 from public.app_notifications n
         where n.dedupe_key = 'year_in_travel:' || v_year || ':' || t.uid
      )
      and not exists (
        select 1 from public.app_notifications n
         where n.user_id = t.uid
           and n.type in ('year_in_travel', 'weekly_streak')
           and n.created_at > p_now - interval '48 hours'
      );

  elsif p_campaign = 'weekly_streak' then
    return query
    with first_seen as (
      select cp.user_id as uid, cp.content_id, min(cp.created_at) as first_at
        from public.content_progress cp
       group by cp.user_id, cp.content_id
    ),
    weekly as (
      select fs.uid,
             date_trunc('week', (fs.first_at at time zone 'UTC'))::date as wk,
             count(*)::integer as cnt
        from first_seen fs
       group by fs.uid, date_trunc('week', (fs.first_at at time zone 'UTC'))::date
    ),
    qualifying as (
      select w.uid, w.wk,
             (w.wk - (row_number() over (partition by w.uid order by w.wk))::integer * 7) as grp
        from weekly w
       where w.cnt >= v_goal
    ),
    islands as (
      select q.uid, q.grp, max(q.wk) as last_wk, count(*)::integer as len
        from qualifying q
       group by q.uid, q.grp
    ),
    candidates as (
      select i.uid, i.len as streak
        from islands i
       where i.last_wk = v_this_week - 7            -- streak is alive through last week
    )
    select
      c.uid,
      (
        select d.language_code
          from public.device_push_tokens d
         where d.user_id = c.uid and d.enabled
         order by d.last_seen_at desc
         limit 1
      ),
      v_year,
      v_this_week,
      c.streak,
      coalesce((select w.cnt from weekly w where w.uid = c.uid and w.wk = v_this_week), 0)
    from candidates c
    where coalesce((select w.cnt from weekly w where w.uid = c.uid and w.wk = v_this_week), 0) < v_goal
      and exists (select 1 from public.device_push_tokens d where d.user_id = c.uid and d.enabled)
      and not exists (
        select 1 from public.app_notifications n
         where n.dedupe_key = 'weekly_streak:' || v_this_week || ':' || c.uid
      )
      and not exists (
        select 1 from public.app_notifications n
         where n.user_id = c.uid
           and n.type in ('year_in_travel', 'weekly_streak')
           and n.created_at > p_now - interval '48 hours'
      );

  else
    raise exception 'unknown campaign %', p_campaign;
  end if;
end;
$$;

revoke all on function public.smart_push_targets(text, timestamptz, integer) from public, anon, authenticated;
grant execute on function public.smart_push_targets(text, timestamptz, integer) to service_role;
