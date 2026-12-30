-- Allow one dish photo in several cities, and bring back the open-license picks.
drop index if exists public.image_resolutions_unique_url;

insert into public.image_resolutions
select distinct on (b.image_url) b.*
from public.image_resolutions_backup_20261229 b
where b.provider in ('wikimedia', 'openverse')
  and not exists (
    select 1 from public.image_resolutions r
    where r.cache_key = b.cache_key or r.image_url = b.image_url)
order by b.image_url, b.score desc
on conflict do nothing;
