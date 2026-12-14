# Edible Supabase Security Update — 2026-10-12

This note corrects and extends `SECURITY_HARDENING_2026-09-20.md`.

## Correction to the 2026-09-20 note
Item 3 of that note says `resolve-content-image` requires a valid access token.
The deployed code and `config.toml` (`verify_jwt = false`) intentionally keep it
**reachable without login**, because Explore must work before sign-in. Only
signed-in users were rate-limited; anonymous callers were not limited at all,
so a script could burn the Pexels / Unsplash / Wikimedia quotas.

## Fix
- New migration `20261012000002_image_resolution_anon_rate_limit.sql`:
  per-client hourly counter table + `consume_image_resolution_anon_rate_limit`
  (service_role only, clients have no privileges).
- `resolve-content-image` now hashes the caller IP (SHA-256, raw IP never stored)
  and allows 150 uncached resolutions per hash per UTC hour. Cached images are
  still served without counting. If the limiter is unavailable the function
  fails open for anonymous callers so Explore keeps working.
- `verify_jwt` stays `false` for this function. Do not change it.

## Community moderation (new)
Migration `20261012000001_community_moderation.sql`:
- `community_post_reports` (no client privileges), `report_community_post` RPC.
- A reported post disappears for the reporter immediately; after 3 distinct
  reporters it is hidden for everyone (`is_hidden`), restorable by an operator.
- `get_community_feed` hides hidden posts, posts the caller reported and
  posts of users in a block relationship (either direction).
- Direct reads of `community_posts` no longer expose hidden posts.

Operator queries are documented at the top of the migration file.
