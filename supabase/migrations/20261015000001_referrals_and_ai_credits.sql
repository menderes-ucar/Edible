-- Edible: invite friends -> free AI trip plans.
--
-- Reward: when someone joins with your invite code, BOTH of you get 5 free AI
-- plans (credits). Credits let non-premium users use the AI travel assistant;
-- premium users keep using their daily quota. Everything is service-role or
-- security-definer only; clients have no table privileges.
--
-- Abuse limits: a code can be redeemed once per invitee, never by its owner,
-- and a referrer earns at most 50 credits (10 friends) from invites. Fake
-- accounts can still collect their own 5 credits, which costs a few cents; the
-- caps keep that bounded.

create table if not exists public.assistant_credits (
  user_id uuid primary key references auth.users(id) on delete cascade,
  balance integer not null default 0 check (balance >= 0),
  earned_from_referrals integer not null default 0 check (earned_from_referrals >= 0),
  updated_at timestamptz not null default now()
);

create table if not exists public.referral_codes (
  user_id uuid primary key references auth.users(id) on delete cascade,
  code text not null unique check (code ~ '^[A-Z2-9]{8}$'),
  created_at timestamptz not null default now()
);

create table if not exists public.referral_redemptions (
  invitee_id uuid primary key references auth.users(id) on delete cascade,
  referrer_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  check (invitee_id <> referrer_id)
);
create index if not exists referral_redemptions_referrer_idx
  on public.referral_redemptions(referrer_id);

alter table public.assistant_credits enable row level security;
alter table public.referral_codes enable row level security;
alter table public.referral_redemptions enable row level security;
revoke all on table public.assistant_credits from public, anon, authenticated;
revoke all on table public.referral_codes from public, anon, authenticated;
revoke all on table public.referral_redemptions from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Code generation (unambiguous alphabet: no 0/O/1/I/L)
-- ---------------------------------------------------------------------------
create or replace function public._generate_referral_code()
returns text
language plpgsql
volatile
as $$
declare
  alphabet constant text := 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  result text := '';
  i integer;
begin
  for i in 1..8 loop
    result := result || substr(alphabet, 1 + floor(random() * length(alphabet))::integer, 1);
  end loop;
  return result;
end;
$$;
revoke all on function public._generate_referral_code() from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Client RPC: my code, my credits, my referral count (creates the code lazily)
-- ---------------------------------------------------------------------------
create or replace function public.get_my_referral_info()
returns table (code text, credits integer, referrals integer, earned integer)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_me uuid := auth.uid();
  v_code text;
  v_try integer := 0;
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;

  select rc.code into v_code from public.referral_codes rc where rc.user_id = v_me;
  while v_code is null and v_try < 10 loop
    v_try := v_try + 1;
    begin
      insert into public.referral_codes(user_id, code)
      values (v_me, public._generate_referral_code())
      on conflict (user_id) do nothing;
      select rc.code into v_code from public.referral_codes rc where rc.user_id = v_me;
    exception when unique_violation then
      v_code := null; -- random collision with someone else's code: retry
    end;
  end loop;

  if v_code is null then
    raise exception 'could not create referral code';
  end if;

  return query
  select
    v_code,
    coalesce((select c.balance from public.assistant_credits c where c.user_id = v_me), 0),
    (select count(*)::integer from public.referral_redemptions r where r.referrer_id = v_me),
    coalesce((select c.earned_from_referrals from public.assistant_credits c where c.user_id = v_me), 0);
end;
$$;

-- ---------------------------------------------------------------------------
-- Client RPC: redeem an invite code. Returns a status string.
-- ---------------------------------------------------------------------------
create or replace function public.redeem_referral_code(p_code text)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  c_reward constant integer := 5;
  c_referrer_cap constant integer := 50;
  v_me uuid := auth.uid();
  v_code text := upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
  v_referrer uuid;
  v_inserted integer;
  v_referrer_earned integer;
begin
  if v_me is null then
    raise exception 'authentication required';
  end if;

  if v_code !~ '^[A-Z2-9]{8}$' then
    return 'invalid_code';
  end if;

  select rc.user_id into v_referrer from public.referral_codes rc where rc.code = v_code;
  if v_referrer is null then
    return 'invalid_code';
  end if;
  if v_referrer = v_me then
    return 'own_code';
  end if;

  select coalesce(c.earned_from_referrals, 0) into v_referrer_earned
    from public.assistant_credits c where c.user_id = v_referrer;
  v_referrer_earned := coalesce(v_referrer_earned, 0);
  if v_referrer_earned >= c_referrer_cap then
    return 'limit_reached';
  end if;

  -- one redemption per invitee, enforced by the primary key (race safe)
  insert into public.referral_redemptions(invitee_id, referrer_id)
  values (v_me, v_referrer)
  on conflict (invitee_id) do nothing;
  get diagnostics v_inserted = row_count;
  if v_inserted = 0 then
    return 'already_redeemed';
  end if;

  insert into public.assistant_credits(user_id, balance, earned_from_referrals)
  values (v_me, c_reward, c_reward)
  on conflict (user_id) do update
    set balance = public.assistant_credits.balance + c_reward,
        earned_from_referrals = public.assistant_credits.earned_from_referrals + c_reward,
        updated_at = now();

  insert into public.assistant_credits(user_id, balance, earned_from_referrals)
  values (v_referrer, c_reward, c_reward)
  on conflict (user_id) do update
    set balance = public.assistant_credits.balance + c_reward,
        earned_from_referrals = public.assistant_credits.earned_from_referrals + c_reward,
        updated_at = now();

  return 'ok';
end;
$$;

-- ---------------------------------------------------------------------------
-- Client RPC: what may I use? (drives the assistant gate in the app)
-- ---------------------------------------------------------------------------
create or replace function public.get_my_assistant_access()
returns table (premium boolean, credits integer)
language sql
stable
security definer
set search_path = public
as $$
  select
    public.is_premium_user(auth.uid()),
    coalesce((select c.balance from public.assistant_credits c where c.user_id = auth.uid()), 0);
$$;

-- ---------------------------------------------------------------------------
-- Service-role only: consume / refund one credit (used by the Edge Function)
-- ---------------------------------------------------------------------------
create or replace function public.consume_assistant_credit(p_user_id uuid)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  v_balance integer;
begin
  update public.assistant_credits
     set balance = balance - 1, updated_at = now()
   where user_id = p_user_id and balance > 0
  returning balance into v_balance;
  return v_balance is not null;
end;
$$;

create or replace function public.refund_assistant_credit(p_user_id uuid)
returns void
language sql
security definer
set search_path = public
as $$
  update public.assistant_credits
     set balance = balance + 1, updated_at = now()
   where user_id = p_user_id;
$$;

revoke all on function public.get_my_referral_info() from public, anon;
revoke all on function public.redeem_referral_code(text) from public, anon;
revoke all on function public.get_my_assistant_access() from public, anon;
grant execute on function public.get_my_referral_info() to authenticated;
grant execute on function public.redeem_referral_code(text) to authenticated;
grant execute on function public.get_my_assistant_access() to authenticated;

revoke all on function public.consume_assistant_credit(uuid) from public, anon, authenticated;
revoke all on function public.refund_assistant_credit(uuid) from public, anon, authenticated;
grant execute on function public.consume_assistant_credit(uuid) to service_role;
grant execute on function public.refund_assistant_credit(uuid) to service_role;
