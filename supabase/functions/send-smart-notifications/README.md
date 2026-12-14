# send-smart-notifications

Two automatic push campaigns on top of your existing FCM setup:

| campaign | who | when (suggested) |
|---|---|---|
| `year_in_travel` | users with at least one trip this year | once, 20 Dec 12:00 UTC (the function refuses to send outside 15-31 Dec) |
| `weekly_streak` | users who kept a weekly-goal streak through last week but have not reached this week's goal | Sunday 14:00 UTC (17:00 in Turkey) |

Built-in limits: only users with an enabled device; never the same campaign twice (unique `dedupe_key`);
at most one smart push per user per 48 hours; a dead FCM token is disabled, a temporary FCM error is not.

## Setup (once)
Nothing new if the daily notification already works:
- secret `FCM_SERVICE_ACCOUNT_JSON` (already set for `send-daily-discovery`)
- cron secret: uses `SMART_NOTIFICATION_CRON_SECRET`, or falls back to `DAILY_NOTIFICATION_CRON_SECRET`

```
supabase db push                                   # adds smart_push_targets
supabase functions deploy send-smart-notifications
```

## Test it safely FIRST (sends nothing)
```
curl -X POST https://<PROJECT_REF>.supabase.co/functions/v1/send-smart-notifications \
  -H "Content-Type: application/json" -H "x-edible-cron-secret: <SECRET>" \
  -d '{"campaign":"weekly_streak","dryRun":true}'
```
Returns `{ "targets": N, "byLanguage": { ... } }`. `dryRun` ignores the December window, writes no inbox rows
and sends no push.

## Schedule (Supabase SQL editor; needs the pg_cron and pg_net extensions)
```sql
select cron.schedule('smart-weekly-streak', '0 14 * * 0', $$
  select net.http_post(
    url := 'https://<PROJECT_REF>.supabase.co/functions/v1/send-smart-notifications',
    headers := jsonb_build_object('Content-Type','application/json','x-edible-cron-secret','<SECRET>'),
    body := '{"campaign":"weekly_streak"}'::jsonb);
$$);

select cron.schedule('smart-year-in-travel', '0 12 20 12 *', $$
  select net.http_post(
    url := 'https://<PROJECT_REF>.supabase.co/functions/v1/send-smart-notifications',
    headers := jsonb_build_object('Content-Type','application/json','x-edible-cron-secret','<SECRET>'),
    body := '{"campaign":"year_in_travel"}'::jsonb);
$$);
```
Tip: keep the secret in Supabase Vault instead of writing it into the cron command.
Remove a schedule with `select cron.unschedule('smart-weekly-streak');`.

## Good to know
- The weekly goal here is 3 and must match `CalculateWeeklyGoal.defaultGoal` in the app.
- Weeks are Monday-Sunday in UTC on the server; the app shows local-time weeks. Around the week boundary a user
  can differ by a few hours; fine for a nudge.
- Tapping the notification opens `/visits` (Year in Travel) or `/passport` (weekly goal card).
- There is no per-category opt-out yet: users can still disable notifications in the phone settings, and
  disabled tokens are skipped.
