"""Free pass for items without a picture, using the Pixabay API (no cost,
no attribution required). Run in the project folder:
    python tool/fill_pixabay.py 20      (try 20 first; no number = all)
Env: PIXABAY_API_KEY, SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY (secret)."""
import csv, hashlib, json, os, re, sys, time, urllib.error, urllib.parse, urllib.request
import seed_images as s

SKIP = re.compile(r'local (cuisine|snack|culture|museum|drink)|traditional drink|regional product|'
                  r'signature food|city (landmark|culture)|historic district|seasonal|Ã|Ä±|Å|á»', re.I)
# words that say nothing about what the picture should show
FILLER = {'culture', 'tradition', 'tasting', 'etiquette', 'walk', 'local', 'heritage',
          'experience', 'quarter', 'area', 'style', 'historic', 'old'}

def call(url, headers=None, data=None):
    req = urllib.request.Request(url, data, {'User-Agent': s.UA, **(headers or {})})
    with urllib.request.urlopen(req, timeout=60) as res:
        return res.read()

def search(query):
    params = urllib.parse.urlencode({'key': os.environ['PIXABAY_API_KEY'], 'q': query[:100],
                                     'image_type': 'photo', 'safesearch': 'true', 'per_page': 30})
    time.sleep(0.8)  # limit is 100 requests per minute
    return json.loads(call('https://pixabay.com/api/?' + params))['hits']

def pick(title, city, country, category, used):
    place = s.words(f'{city} {country}')
    core = [w for w in re.findall(r'[^\W_]+', title) if not s.words(w) & (place | FILLER)]
    if not core:
        return None
    # a specific place must match every word; a dish or theme only its main noun
    need = s.words(' '.join(core)) if category == 'place' else s.words(core[-1])
    query = title if category == 'place' else ' '.join(core)
    for hit in search(query):
        if hit['id'] not in used and need and need <= s.words(hit['tags']):
            return hit

def main():
    base = os.environ['SUPABASE_URL'].rstrip('/')
    key = os.environ['SUPABASE_SERVICE_ROLE_KEY']
    auth = {'apikey': key, 'Authorization': 'Bearer ' + key}
    as_json = {**auth, 'Content-Type': 'application/json'}
    try:
        call(f'{base}/storage/v1/bucket', as_json,
             json.dumps({'id': 'content-images', 'name': 'content-images', 'public': True}).encode())
    except urllib.error.HTTPError as e:
        if e.code not in (400, 409):
            raise
    with open(s.STATE, encoding='utf-8') as f:
        done = json.load(f)
    rows = {}
    with open('tooling/catalog_inventory.csv', encoding='utf-8-sig', newline='') as f:
        for r in csv.DictReader(f):
            item = (r['title'], r['city'], r['country'])
            rows['|'.join(map(s.normalize, item))] = (*item, (r.get('category') or '').split('.')[-1].lower())
    todo = [k for k, v in done.items() if not v and k in rows and not SKIP.search(rows[k][0])]
    if len(sys.argv) > 1:
        todo = todo[:int(sys.argv[1])]
    used, by_title, filled = set(), {}, 0
    for n, k in enumerate(todo, 1):
        title, city, country, category = rows[k]
        try:
            url, page = by_title.get(s.normalize(title), (None, None))
            if not url:
                hit = pick(title, city, country, category, used)
                if not hit:
                    print(f'{n}/{len(todo)} {title}: -')
                    continue
                used.add(hit['id'])
                name = f"pixabay-{hit['id']}.jpg"
                call(f'{base}/storage/v1/object/content-images/{name}',
                     {**auth, 'Content-Type': 'image/jpeg', 'x-upsert': 'true'}, call(hit['largeImageURL']))
                url, page = f'{base}/storage/v1/object/public/content-images/{name}', hit['pageURL']
                by_title[s.normalize(title)] = (url, page)
            row = {'cache_key': k, 'title': title, 'city': city, 'country': country, 'image_url': url,
                   'provider': 'pixabay', 'source_url': page, 'attribution': 'Pixabay', 'score': 1}
            call(f'{base}/rest/v1/image_resolutions?on_conflict=cache_key',
                 {**as_json, 'Prefer': 'resolution=merge-duplicates'}, json.dumps(row).encode())
            done[k] = [title, city, country, url, page, 'en']
            with open(s.STATE, 'w', encoding='utf-8') as f:
                json.dump(done, f, ensure_ascii=False)
            filled += 1
            print(f'{n}/{len(todo)} {title}: OK')
        except Exception as error:
            print(f'{n}/{len(todo)} {title}: ERROR {error}')
    print(f'{filled} filled, {len(todo) - filled} still empty')

if __name__ == '__main__':
    main()
