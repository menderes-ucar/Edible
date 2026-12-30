"""Resolve every catalog image once, so users never wait.
Usage: SUPABASE_URL=... SUPABASE_ANON_KEY=... python tool/prefill_images.py path/to/catalog_inventory.csv
Safe to re-run: resolved items are returned from the cache."""
import csv, json, os, sys, time, urllib.request, urllib.error

url = os.environ['SUPABASE_URL'].rstrip('/') + '/functions/v1/resolve-content-image'
key = os.environ['SUPABASE_ANON_KEY']
seen, missing = set(), []
with open(sys.argv[1], encoding='utf-8-sig', newline='') as f:
    rows = list(csv.DictReader(f))
limit = int(sys.argv[2]) if len(sys.argv) > 2 else len(rows)
for i, row in enumerate(rows[:limit], 1):
    body = {k: (row.get(k) or '').strip() for k in ('title', 'city', 'country')}
    item = tuple(body.values())
    if not body['title'] or item in seen:
        continue
    seen.add(item)
    body['locale'] = 'en-US'
    req = urllib.request.Request(url, json.dumps(body).encode(), {
        'Content-Type': 'application/json', 'apikey': key, 'Authorization': 'Bearer ' + key})
    try:
        with urllib.request.urlopen(req, timeout=40) as res:
            if not json.load(res):
                missing.append(item)
    except urllib.error.HTTPError as e:
        if e.code == 429:
            sys.exit('Rate limit reached; run again in an hour.')
        missing.append(item)
    except Exception:
        missing.append(item)
    print(f'{i}/{len(rows)} {body["title"]} ({len(missing)} without image)')
    time.sleep(1)
with open('images_missing.csv', 'w', encoding='utf-8', newline='') as f:
    csv.writer(f).writerows([('title', 'city', 'country'), *missing])
