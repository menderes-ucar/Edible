"""Find photos from your own computer and write SQL for Supabase.
python tool/seed_images.py tooling/catalog_inventory.csv [limit]
Output: image_seed_1.sql, ... (paste into the Supabase SQL Editor). Re-running resumes."""
import csv, json, os, re, sys, time, unicodedata, urllib.error, urllib.parse, urllib.request

UA = 'EdibleImageSeeder/1.0 (' + os.environ.get('CONTACT', 'com.mndrs.edible') + ')'
GENERIC = {'walls', 'castle', 'mosque', 'museum', 'bazaar', 'market', 'walk', 'culture',
           'tradition', 'old', 'town', 'house', 'houses', 'tower', 'bridge', 'park', 'church'}
PLACEHOLDER = re.compile(r'Regional Product|Signature Food|Local (Drink|Museum)|City (Landmark|Culture)|'
                         r'Historic District|Seasonal fruit', re.I)
STATE = 'image_seed_cache.json'

def words(text):
    text = unicodedata.normalize('NFKD', text.lower().replace('ı', 'i'))
    text = ''.join(c for c in text if not unicodedata.combining(c))
    return {w[:-1] if len(w) > 3 and w.endswith('s') else w for w in re.findall(r'[^\W_]+', text)}

def normalize(text):  # must equal the app / Edge Function cache key
    kept = ''.join(c if unicodedata.category(c)[0] in 'LN' else ' ' for c in text.strip().lower())
    return ' '.join(kept.split())

def fetch(lang, query):
    params = urllib.parse.urlencode({
        'action': 'query', 'format': 'json', 'generator': 'search', 'gsrsearch': query,
        'gsrlimit': 5, 'prop': 'pageimages|info', 'inprop': 'url',
        'piprop': 'thumbnail', 'pithumbsize': 960, 'pilimit': 5})
    req = urllib.request.Request(f'https://{lang}.wikipedia.org/w/api.php?{params}', headers={'User-Agent': UA})
    for _ in range(4):
        try:
            with urllib.request.urlopen(req, timeout=30) as res:
                pages = json.load(res).get('query', {}).get('pages', {})
            time.sleep(0.5)
            return sorted(pages.values(), key=lambda p: p.get('index', 99))
        except urllib.error.HTTPError as e:
            if e.code != 429:
                raise
            time.sleep(int(e.headers.get('Retry-After') or 30))
    raise RuntimeError('Wikipedia is rate limiting; try again later')

def find(title, city, country):
    place = words(f'{city} {country}')
    wanted = words(title)
    core = wanted - place
    langs = ['en', 'tr'] if country in ('', 'Türkiye', 'Turkey') else ['en']
    for lang in langs:
        query = title if not city or words(city) <= wanted else f'{title} {city}'
        for page in fetch(lang, query):
            common = wanted & words(page['title'])
            if page.get('thumbnail') and len(common) * 2 >= len(wanted) and (common - place or not core):
                return lang, page
    # Without the city: accept only a page named exactly like the item.
    plain = [w for w in title.split() if words(w) & core]
    for query in dict.fromkeys((title, ' '.join(plain))):
        target = words(query)
        if target and not target <= GENERIC:
            for lang in langs:
                for page in fetch(lang, query):
                    if page.get('thumbnail') and words(page['title']) == target:
                        return lang, page
    return None

def quote(value):
    return "'" + str(value).replace("'", "''") + "'" if value else 'null'

def main():
    with open(sys.argv[1], encoding='utf-8-sig', newline='') as f:
        rows = list(csv.DictReader(f))
    items = list(dict.fromkeys(
        tuple((r.get(k) or '').strip() for k in ('title', 'city', 'country')) for r in rows))
    items = [i for i in items if i[0] and not PLACEHOLDER.search(i[0])]
    if len(sys.argv) > 2:
        items = items[:int(sys.argv[2])]
    done = json.load(open(STATE, encoding='utf-8')) if os.path.exists(STATE) else {}
    for n, (title, city, country) in enumerate(items, 1):
        key = '|'.join(map(normalize, (title, city, country)))
        if not done.get(key):  # misses are retried
            try:
                hit = find(title, city, country)
            except Exception as error:
                print(f'ERROR {title}: {error}')
                continue
            done[key] = hit and [title, city, country, hit[1]['thumbnail']['source'],
                                 hit[1].get('fullurl', ''), hit[0]]
            with open(STATE, 'w', encoding='utf-8') as f:
                json.dump(done, f, ensure_ascii=False)
        found = sum(bool(v) for v in done.values())
        print(f'{n}/{len(items)} {title}: {"OK" if done[key] else "-"} (total found {found})')
    write_sql(done)

def write_sql(done):
    values = [
        f"({quote(k)},{quote(t)},{quote(c)},{quote(co)},{quote(img)},'wikipedia',{quote(src)},"
        f"'Wikipedia ({lang}) · Wikimedia Commons',1.2)"
        for k, v in done.items() if v for t, c, co, img, src, lang in [v]]
    for part, start in enumerate(range(0, len(values), 500), 1):
        with open(f'image_seed_{part}.sql', 'w', encoding='utf-8') as f:
            f.write('insert into public.image_resolutions\n'
                    '(cache_key,title,city,country,image_url,provider,source_url,attribution,score)\nvalues\n'
                    + ',\n'.join(values[start:start + 500])
                    + '\non conflict (cache_key) do update set image_url=excluded.image_url,'
                      ' provider=excluded.provider, source_url=excluded.source_url,'
                      ' attribution=excluded.attribution, score=excluded.score\n'
                      "where image_resolutions.provider <> 'manual';\n")
    print(f'{len(values)} photos written to image_seed_*.sql')

if __name__ == '__main__':
    main()
