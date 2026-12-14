-- Edible: server-side guard rails for the AI travel assistant.
--
-- The assistant calls a paid LLM, so premium status and a daily quota must be
-- enforced on the server (client checks alone can be bypassed). All objects
-- are only reachable by the service role, i.e. by the `travel-assistant` Edge
-- Function. Clients have no privileges here.

create table if not exists public.assistant_usage (
  user_id uuid not null references auth.users(id) on delete cascade,
  usage_date date not null default ((now() at time zone 'utc')::date),
  request_count integer not null default 0 check (request_count >= 0),
  updated_at timestamptz not null default now(),
  primary key (user_id, usage_date)
);

alter table public.assistant_usage enable row level security;
revoke all on table public.assistant_usage from public, anon, authenticated;

-- Atomically counts one request for today (UTC). Returns false when the user
-- has already used the daily limit (the request is then NOT counted).
create or replace function public.consume_assistant_quota(
  p_user_id uuid,
  p_daily_limit integer default 30
)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  v_today date := (now() at time zone 'utc')::date;
  v_count integer;
begin
  if p_user_id is null or p_daily_limit is null or p_daily_limit < 1 then
    return false;
  end if;

  insert into public.assistant_usage(user_id, usage_date, request_count)
  values (p_user_id, v_today, 0)
  on conflict (user_id, usage_date) do nothing;

  update public.assistant_usage
     set request_count = request_count + 1,
         updated_at = now()
   where user_id = p_user_id
     and usage_date = v_today
     and request_count < p_daily_limit
  returning request_count into v_count;

  -- no row updated => limit already reached
  return v_count is not null;
end;
$$;

-- Gives one request back (used when the LLM call failed, so users are not
-- charged quota for errors).
create or replace function public.refund_assistant_quota(p_user_id uuid)
returns void
language sql
security definer
set search_path = public
as $$
  update public.assistant_usage
     set request_count = greatest(request_count - 1, 0),
         updated_at = now()
   where user_id = p_user_id
     and usage_date = (now() at time zone 'utc')::date;
$$;

-- Premium = active/trialing premium plan that has not expired. The webhook
-- (`revenuecat-webhook`) keeps public.user_subscriptions up to date.
create or replace function public.is_premium_user(p_user_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
      from public.user_subscriptions s
     where s.user_id = p_user_id
       and s.plan = 'premium'
       and s.status in ('active', 'trialing')
       and (s.expires_at is null or s.expires_at > now())
  );
$$;

revoke all on function public.consume_assistant_quota(uuid, integer) from public, anon, authenticated;
revoke all on function public.refund_assistant_quota(uuid) from public, anon, authenticated;
revoke all on function public.is_premium_user(uuid) from public, anon, authenticated;
grant execute on function public.consume_assistant_quota(uuid, integer) to service_role;
grant execute on function public.refund_assistant_quota(uuid) to service_role;
grant execute on function public.is_premium_user(uuid) to service_role;
