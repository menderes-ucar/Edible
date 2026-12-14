-- Edible: rate limit for anonymous (not signed-in) image resolution requests.
--
-- Explore must keep working before login, so the resolve-content-image Edge
-- Function stays reachable without a JWT. Previously only signed-in users were
-- limited, which left the function open to scripted abuse that would burn the
-- Pexels / Unsplash / Wikimedia quotas. Anonymous callers are now limited per
-- hashed client IP per UTC hour (the Edge Function hashes the IP; raw IPs are
-- never stored).

create table if not exists public.image_resolution_anon_rate_limits (
  client_key text not null check (char_length(client_key) between 8 and 128),
  window_start timestamptz not null,
  request_count integer not null default 0 check (request_count >= 0),
  updated_at timestamptz not null default now(),
  primary key (client_key, window_start)
);

alter table public.image_resolution_anon_rate_limits enable row level security;
revoke all on table public.image_resolution_anon_rate_limits from public, anon, authenticated;

create index if not exists image_resolution_anon_rate_limits_window_idx
  on public.image_resolution_anon_rate_limits(window_start);

create or replace function public.consume_image_resolution_anon_rate_limit(
  p_client_key text,
  p_limit integer default 150
)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  v_window timestamptz := date_trunc('hour', now());
  v_count integer;
begin
  if p_client_key is null or char_length(p_client_key) < 8 or p_limit < 1 then
    return false;
  end if;

  insert into public.image_resolution_anon_rate_limits(client_key, window_start, request_count, updated_at)
  values (p_client_key, v_window, 1, now())
  on conflict (client_key, window_start)
  do update set
    request_count = public.image_resolution_anon_rate_limits.request_count + 1,
    updated_at = now()
  returning request_count into v_count;

  -- Opportunistic cleanup of old windows.
  delete from public.image_resolution_anon_rate_limits
  where window_start < now() - interval '48 hours';

  return v_count <= p_limit;
end;
$$;

revoke all on function public.consume_image_resolution_anon_rate_limit(text, integer) from public, anon, authenticated;
grant execute on function public.consume_image_resolution_anon_rate_limit(text, integer) to service_role;
