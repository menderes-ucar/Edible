"""Add photographer + licence to every seeded photo and drop broken-text rows.
Run in the project folder; writes image_credits.sql."""
import html, json, re, time, urllib.parse, urllib.request
import seed_images as s

def file_of(url):
    m = re.search(r'/wikipedia/(\w+)/(thumb/)?\w/\w\w/([^/?]+)', url)
    if m:
        site = 'commons.wikimedia.org' if m[1] == 'commons' else f'{m[1]}.wikipedia.org'
        return site, urllib.parse.unquote(m[3]).replace('_', ' ')

def plain(value):
    return ' '.join(html.unescape(re.sub(r'<[^>]+>', ' ', value or '')).split())[:80]

def credits(site, names):
    query = urllib.parse.urlencode({'action': 'query', 'format': 'json', 'prop': 'imageinfo',
        'iiprop': 'extmetadata|url', 'titles': '|'.join('File:' + n for n in names)}).encode()
    req = urllib.request.Request(f'https://{site}/w/api.php', query, {'User-Agent': s.UA})
    with urllib.request.urlopen(req, timeout=60) as res:
        data = json.load(res)['query']
    back = {n['to']: n['from'] for n in data.get('normalized', [])}
    out = {}
    for page in data['pages'].values():
        for info in page.get('imageinfo', []):
            meta = info.get('extmetadata', {})
            get = lambda k: plain(meta.get(k, {}).get('value'))
            text = ' · '.join(x for x in (get('Artist'), get('LicenseShortName'), 'Wikimedia') if x)
            out[back.get(page['title'], page['title'])[5:]] = (text, info.get('descriptionurl', ''))
    return out

def main():
    with open(s.STATE, encoding='utf-8') as f:
        done = json.load(f)
    groups = {}
    for v in done.values():
        hit = v and file_of(v[3])
        if hit:
            groups.setdefault(hit[0], {}).setdefault(hit[1], []).append(v[3])
    sql = ["delete from public.image_resolutions where provider <> 'manual' and title ~ '(Ã|Ä±|Ä°|Å|Æ°|á»|áº)';"]
    for site, files in groups.items():
        names = list(files)
        for i in range(0, len(names), 40):
            for name, (text, page) in credits(site, names[i:i + 40]).items():
                for url in set(files.get(name, [])):
                    sql.append(f'update public.image_resolutions set attribution={s.quote(text)}, '
                               f'source_url={s.quote(page)} where image_url={s.quote(url)};')
            print(f'{site}: {min(i + 40, len(names))}/{len(names)}')
            time.sleep(1)
    with open('image_credits.sql', 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql))
    print(f'{len(sql) - 1} credits written to image_credits.sql')

if __name__ == '__main__':
    main()
