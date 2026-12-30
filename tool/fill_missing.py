"""Second pass: give missing food, fruit, drink and culture items the photo of
their general Wikipedia article. Run after seed_images.py, in the same folder."""
import json, re, time, urllib.parse, urllib.request
import seed_images as s

# "phrase in the item title=English Wikipedia article"; first match wins.
ALIASES = """mint tea=Maghrebi mint tea
thai iced tea=Thai tea
thai tea=Thai tea
yuja cha=Yuja tea
omija tea=Omija-cha
mountain tea=Sideritis
herbal tea=Herbal tea
green tea=Green tea
sherbet=Sharbat
karkade=Hibiscus tea
jamaica=Hibiscus tea
koshari=Kushari
foul=Ful medames
konafa=Knafeh
couscous=Couscous
msemen=Msemen
rfissa=Rfissa
harira=Harira
tagine=Tajine
chebakia=Chebakia
tanjia=Tangia
makroud=Makroudh
orange juice=Orange juice
apple juice=Apple juice
grape juice=Grape juice
coconut water=Coconut water
apple spritzer=Apfelschorle
apfelschorle=Apfelschorle
brezel=Pretzel
apfelstrudel=Apple strudel
kasnocken=Käsespätzle
tafelspitz=Tafelspitz
stroopwafel=Stroopwafel
apple pie=Apple pie
hot chocolate=Hot chocolate
chocolat chaud=Hot chocolate
chocolate=Chocolate
cheese plate=Cheese
cheese tasting=Cheese
goat cheese=Goat cheese
melon pan=Melonpan
loukoumades=Loukoumades
pintxos=Pincho
hotteok=Hotteok
dakgangjeong=Dakgangjeong
som tam=Green papaya salad
sai ua=Sai ua
luqaimat=Luqaimat
machboos=Kabsa
boza=Boza
dibek coffee=Turkish coffee
mirra coffee=Arabic coffee
filter coffee=Drip coffee
coffee=Coffee
espresso=Espresso
caffe=Espresso
cinnamon bun=Cinnamon roll
salmon soup=Lohikeitto
fried liver=Arnavut ciğeri
ali nazik=Ali nazik kebab
borek=Börek
strawberr=Strawberry
cherries=Cherry
fig=Common fig
mulberr=Morus (plant)
peach=Peach
apple=Apple
pear=Pear
plum=Plum
melon=Melon
grapes=Grape
berries=Berry
dates=Date palm
almond=Almond
olives=Olive
honey=Honey
pepper=Capsicum
sardine=Sardines as food
grilled fish=Fish as food
kiwi=Kiwifruit
banana=Banana
chestnut=Chestnut
pumpkin seed=Pumpkin seed
pottery=Pottery
flamenco=Flamenco
highland festival=Festival"""

def repair(text):  # fixes "ColÃ³n" -> "Colón"
    try:
        return text.encode('cp1252').decode('utf-8')
    except UnicodeError:
        return text

def article_for(title):
    text = ' ' + ' '.join(s.normalize(title).replace('ı', 'i').replace('ö', 'o').split())
    for line in ALIASES.splitlines():
        phrase, article = line.split('=')
        # whole words, plural allowed; "strawberr" also matches its endings
        end = r'(y|ies)' if phrase.endswith('err') else r's?'
        if re.search(f' {re.escape(phrase)}{end} ', text + ' '):
            return article

def lead_images(articles):
    out, names = {}, sorted(set(articles))
    for i in range(0, len(names), 40):
        chunk = names[i:i + 40]
        query = urllib.parse.urlencode({
            'action': 'query', 'format': 'json', 'titles': '|'.join(chunk), 'redirects': 1,
            'prop': 'pageimages|info', 'inprop': 'url', 'piprop': 'thumbnail',
            'pithumbsize': 960, 'pilimit': 50})
        req = urllib.request.Request('https://en.wikipedia.org/w/api.php?' + query, headers={'User-Agent': s.UA})
        with urllib.request.urlopen(req, timeout=60) as res:
            data = json.load(res)['query']
        alias = {n: n for n in chunk}
        for step in ('normalized', 'redirects'):
            moved = {m['from']: m['to'] for m in data.get(step, [])}
            alias = {n: moved.get(t, t) for n, t in alias.items()}
        pages = {p['title']: p for p in data['pages'].values() if p.get('thumbnail')}
        out.update({n: pages[t] for n, t in alias.items() if t in pages})
        time.sleep(1)
    return out

def main():
    with open(s.STATE, encoding='utf-8') as f:
        done = json.load(f)
    missing = [k for k, v in done.items() if not v]
    wanted = {}
    for key in missing:
        title, city, country = key.split('|')
        fixed = s.normalize(repair(title))
        twin = done.get('|'.join((fixed, s.normalize(repair(city)), s.normalize(repair(country)))))
        if fixed != title and twin:
            done[key] = [title, city, country, *twin[3:]]
        elif article_for(title):
            wanted[key] = article_for(title)
    images = lead_images(wanted.values())
    for key, article in wanted.items():
        if article in images:
            title, city, country = key.split('|')
            page = images[article]
            done[key] = [title, city, country, page['thumbnail']['source'], page.get('fullurl', ''), 'en']
    with open(s.STATE, 'w', encoding='utf-8') as f:
        json.dump(done, f, ensure_ascii=False)
    left = [k for k, v in done.items() if not v]
    with open('still_missing.txt', 'w', encoding='utf-8') as f:
        f.write('\n'.join(left))
    print(f'filled {len(missing) - len(left)}, still missing {len(left)} (see still_missing.txt)')
    s.write_sql(done)

if __name__ == '__main__':
    main()
