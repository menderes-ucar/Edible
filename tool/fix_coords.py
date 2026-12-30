"""Replace city-centre pins with exact Wikipedia coordinates where the article
has them (Türkiye catalog). Run in the project folder after seed_images.py."""
import json, math, re, time, urllib.parse, urllib.request
import seed_images as s

PATH = 'lib/features/explore/data/datasources/turkiye_dense_catalog.dart'
ITEM = re.compile(r"cityName: '(?P<city>[^']+)', category: ExploreCategory\.place, title: '(?P<title>[^'\\]+)'"
                  r".*?latitude: (?P<lat>[-\d.]+), longitude: (?P<lon>[-\d.]+),", re.S)

def km(a, b, c, d):
    return 111 * math.hypot(a - c, (b - d) * math.cos(math.radians(a)))

def coords(lang, title):
    query = urllib.parse.urlencode({'action': 'query', 'format': 'json', 'titles': title,
                                    'redirects': 1, 'prop': 'coordinates'})
    req = urllib.request.Request(f'https://{lang}.wikipedia.org/w/api.php?{query}', headers={'User-Agent': s.UA})
    with urllib.request.urlopen(req, timeout=30) as res:
        for page in json.load(res)['query']['pages'].values():
            for c in page.get('coordinates', []):
                return c['lat'], c['lon']

def main():
    with open(s.STATE, encoding='utf-8') as f:
        done = json.load(f)
    with open(PATH, encoding='utf-8', newline='') as f:
        source = f.read()
    fixed, unsure = [], []
    def replace(m):
        key = '|'.join(map(s.normalize, (m['title'], m['city'], 'Türkiye')))
        hit, lang, article = done.get(key), 'tr', m['title']
        if hit and '/wiki/' in hit[4]:
            lang = hit[5]
            article = urllib.parse.unquote(hit[4].split('/wiki/')[1]).replace('_', ' ')
        point = coords(lang, article)
        time.sleep(0.5)
        # a point far from the province is a different place with the same name
        if not point or km(float(m['lat']), float(m['lon']), *point) > 150:
            unsure.append(f"{m['title']} ({m['city']})")
            return m[0]
        fixed.append(m['title'])
        print('OK', m['title'])
        head = m[0][:m.start('lat') - m.start() - len('latitude: ')]
        return f'{head}latitude: {point[0]:.6f}, longitude: {point[1]:.6f},'
    source = ITEM.sub(replace, source)
    with open(PATH, 'w', encoding='utf-8', newline='') as f:
        f.write(source)
    with open('coords_city_only.txt', 'w', encoding='utf-8') as f:
        f.write('\n'.join(unsure))
    print(f'{len(fixed)} exact, {len(unsure)} left at city centre (coords_city_only.txt)')

if __name__ == '__main__':
    main()
