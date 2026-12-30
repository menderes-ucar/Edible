-- Keep a copy, then drop unreliable or repeated image picks so they are resolved again.
create table if not exists public.image_resolutions_backup_20261229 as
  select * from public.image_resolutions;
alter table public.image_resolutions_backup_20261229 enable row level security;

delete from public.image_resolutions
where provider not in ('manual', 'wikipedia');

delete from public.image_resolutions a
using public.image_resolutions b
where a.image_url = b.image_url and a.id > b.id;

create unique index if not exists image_resolutions_unique_url
  on public.image_resolutions (image_url);
