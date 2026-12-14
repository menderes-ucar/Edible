-- Edible: respect each user's notification preferences when sending pushes.
--
-- The app lets users switch push categories off and set quiet hours
-- (table public.notification_preferences, created outside this repo's
-- migrations). The server senders must honour that:
--   discovery_alerts   -> daily discovery
--   memory_throwbacks  -> "your year in travel"
--   achievement_alerts -> weekly streak reminder
-- Rules (same defaults as the app): a missing row or a null category = allowed;
-- quiet hours only apply when quiet_hours_enabled is true, evaluated in the
-- user's own timezone (invalid timezone falls back to UTC); a window such as
-- 22:00-08:00 may wrap midnight.

create or replace function public._in_quiet_hours(
  p_now timestamptz,
  p_timezone text,
  p_start_minute integer,
  p_end_minute integer
)
returns boolean
language plpgsql
stable
as $$
declare
  v_local timestamp;
  v_minute integer;
begin
  begin
    v_local := p_now at time zone coalesce(nullif(trim(p_timezone), ''), 'UTC');
  exception when others then
    v_local := p_now at time zone 'UTC';
  end;
  v_minute := extract(hour from v_local)::integer * 60 + extract(minute from v_local)::integer;

  if p_start_minute is null or p_end_minute is null or p_start_minute = p_end_minute then
    return false;
  end if;
  if p_start_minute < p_end_minute then
    return v_minute >= p_start_minute and v_minute < p_end_minute;
  end if;
  return v_minute >= p_start_minute or v_minute < p_end_minute;   -- wraps midnight
end;
$$;

create or replace function public.users_allowing_push(
  p_user_ids uuid[],
  p_category text,
  p_now timestamptz default now()
)
returns setof uuid
language plpgsql
stable
security definer
set search_path = public
as $$
begin
  if p_category is null or p_category not in
     ('trip_reminders', 'discovery_alerts', 'memory_throwbacks', 'achievement_alerts', 'social_alerts') then
    raise exception 'unknown push category %', p_category;
  end if;

  -- a fresh environment without the table: nobody has opted out yet
  if to_regclass('public.notification_preferences') is null then
    return query select u from unnest(p_user_ids) as u;
    return;
  end if;

  return query
  select u.id
    from unnest(p_user_ids) as u(id)
    left join public.notification_preferences np on np.user_id = u.id
   where coalesce((to_jsonb(np) ->> p_category)::boolean, true) is not false
     and not (
       coalesce(np.quiet_hours_enabled, false)
       and public._in_quiet_hours(
         p_now,
         coalesce(np.timezone, 'UTC'),
         coalesce(np.quiet_start_minutes, 1320),
         coalesce(np.quiet_end_minutes, 480)
       )
     );
end;
$$;

revoke all on function public._in_quiet_hours(timestamptz, text, integer, integer) from public, anon, authenticated;
revoke all on function public.users_allowing_push(uuid[], text, timestamptz) from public, anon, authenticated;
grant execute on function public.users_allowing_push(uuid[], text, timestamptz) to service_role;
