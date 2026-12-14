-- Run ONCE in the Supabase SQL editor (after the 20261214000001 migration).
-- Replace the e-mail(s) below with the account(s) that should be admins.
-- The account must already exist (sign up in the app first).

insert into public.admin_users (user_id)
select u.id
from auth.users u
where lower(u.email) in (
  lower('ADMIN_EMAIL@ornek.com')
  -- , lower('second-admin@ornek.com')
)
on conflict do nothing;

-- Check:  select u.email from public.admin_users a join auth.users u on u.id = a.user_id;
-- Remove: delete from public.admin_users where user_id = (select id from auth.users where email = '...');
