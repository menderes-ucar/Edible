// One-off tool: finds an image for EVERY catalog item and stores it in
// Supabase (`image_resolutions`), so the app never has to search live.
//
// It runs on YOUR computer (a normal home IP is not throttled by Wikipedia the
// way cloud servers are) and tries several sources in order:
//   1. image already stored for the same place in another language
//   2. Wikipedia page by exact title (English + the item's own language)
//   3. Wikipedia search
//   4. Wikidata (the official photo of the item)
//   5. Wikimedia Commons search
//   6. city photo as a last resort (places and culture items only)
//
// Run from the project root (PowerShell), all on ONE line:
//   flutter test test/prewarm_images_test.dart --dart-define=SUPABASE_ANON_KEY=ANON_KEY --dart-define=PREWARM_TOKEN=YOUR_TOKEN
//
// Safe to stop (Ctrl+C) and run again: it continues where it stopped.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:edible/features/explore/data/datasources/explore_local_data_source.dart';

const _supabaseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'https://lylliolgjxmbpawkriww.supabase.co',
);
const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
const _token = String.fromEnvironment('PREWARM_TOKEN');
const _langs = String.fromEnvironment(
  'LANGS',
  defaultValue: 'en,tr,de,fr,es,it,ar,zh,ru,ko,ja,pt,nl',
);
const _workers = int.fromEnvironment('WORKERS', defaultValue: 4);
const _ua = 'EdibleTravelApp/1.0 (catalog image pre-warm; Flutter test script)';

class _Entry {
  _Entry(this.lang, this.id, this.title, this.city, this.country, this.category);
  final String lang, id, title, city, country, category;
  String get key => '${_norm(title)}|${_norm(city)}|${_norm(country)}';
}

class _Img {
  _Img(this.url, this.provider, this.source, this.attribution, this.score);
  final String url, provider, source, attribution;
  final double score;
}

String _norm(String v) => v
    .trim()
    .toLowerCase()
    .replaceAll(RegExp(r'[^\p{L}\p{N} ]', unicode: true), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

List<String> _tokens(String v) =>
    _norm(v).split(' ').where((w) => w.length > 2).toList();

/// Does a Wikipedia/Wikidata title really describe our item?
bool _matches(String item, String found) {
  final a = _tokens(item);
  final b = _tokens(found);
  if (a.isEmpty || b.isEmpty) return false;
  final common = a.where(b.contains).length;
  if (common / a.length >= 0.66) return true;
  return b.every(a.contains);
}

Future<dynamic> _getJson(HttpClient c, Uri uri, {Map<String, String>? headers}) async {
  for (var attempt = 0; attempt < 5; attempt++) {
    try {
      final req = await c.getUrl(uri);
      req.headers.set('Api-User-Agent', _ua);
      headers?.forEach(req.headers.set);
      final res = await req.close().timeout(const Duration(seconds: 30));
      final body = await res.transform(utf8.decoder).join();
      if (res.statusCode == 200) return jsonDecode(body);
      if (res.statusCode == 429 || res.statusCode >= 500) {
        final retry = int.tryParse(res.headers.value('retry-after') ?? '') ?? (4 * (attempt + 1));
        await Future<void>.delayed(Duration(seconds: retry.clamp(2, 60)));
        continue;
      }
      return null;
    } catch (_) {
      await Future<void>.delayed(Duration(seconds: 2 * (attempt + 1)));
    }
  }
  return null;
}

bool _badImage(String url) {
  final u = url.toLowerCase();
  return u.contains('.svg') || u.contains('.gif') || u.contains('.webm') || u.contains('.ogv');
}

Future<_Img?> _wikiExact(HttpClient c, String edition, String title) async {
  final uri = Uri.https('$edition.wikipedia.org', '/w/api.php', {
    'action': 'query', 'titles': title, 'redirects': '1',
    'prop': 'pageimages|pageprops', 'piprop': 'thumbnail', 'pithumbsize': '1200',
    'ppprop': 'disambiguation', 'format': 'json', 'formatversion': '2',
  });
  final data = await _getJson(c, uri);
  if (data is! Map) return null;
  final pages = (data['query'] as Map?)?['pages'];
  if (pages is! List || pages.isEmpty) return null;
  final p = pages.first;
  if (p is! Map || p['missing'] == true) return null;
  if ((p['pageprops'] as Map?)?['disambiguation'] != null) return null;
  final thumb = (p['thumbnail'] as Map?)?['source']?.toString() ?? '';
  if (thumb.isEmpty || _badImage(thumb)) return null;
  final t = p['title'].toString();
  return _Img(thumb, 'wikipedia', 'https://$edition.wikipedia.org/wiki/${Uri.encodeComponent(t.replaceAll(' ', '_'))}', '$t · Wikipedia', 0.9);
}

Future<_Img?> _wikiSearch(HttpClient c, String edition, String itemTitle, String query) async {
  final uri = Uri.https('$edition.wikipedia.org', '/w/api.php', {
    'action': 'query', 'generator': 'search', 'gsrsearch': query, 'gsrlimit': '6',
    'gsrnamespace': '0', 'prop': 'pageimages|pageprops', 'piprop': 'thumbnail',
    'pithumbsize': '1200', 'ppprop': 'disambiguation', 'format': 'json', 'formatversion': '2',
  });
  final data = await _getJson(c, uri);
  if (data is! Map) return null;
  final pages = (data['query'] as Map?)?['pages'];
  if (pages is! List) return null;
  final sorted = pages.whereType<Map>().toList()
    ..sort((x, y) => ((x['index'] as num?) ?? 99).compareTo((y['index'] as num?) ?? 99));
  for (final p in sorted) {
    if ((p['pageprops'] as Map?)?['disambiguation'] != null) continue;
    final thumb = (p['thumbnail'] as Map?)?['source']?.toString() ?? '';
    if (thumb.isEmpty || _badImage(thumb)) continue;
    final t = p['title'].toString();
    if (!_matches(itemTitle, t)) continue;
    return _Img(thumb, 'wikipedia', 'https://$edition.wikipedia.org/wiki/${Uri.encodeComponent(t.replaceAll(' ', '_'))}', '$t · Wikipedia', 0.75);
  }
  return null;
}

Future<_Img?> _wikidata(HttpClient c, String lang, String itemTitle) async {
  final search = await _getJson(c, Uri.https('www.wikidata.org', '/w/api.php', {
    'action': 'wbsearchentities', 'search': itemTitle, 'language': lang,
    'uselang': lang, 'limit': '5', 'format': 'json',
  }));
  if (search is! Map || search['search'] is! List) return null;
  for (final r in (search['search'] as List).whereType<Map>().take(4)) {
    final label = r['label']?.toString() ?? '';
    final id = r['id']?.toString() ?? '';
    if (id.isEmpty || !_matches(itemTitle, label)) continue;
    final ent = await _getJson(c, Uri.https('www.wikidata.org', '/w/api.php', {
      'action': 'wbgetentities', 'ids': id, 'props': 'claims', 'format': 'json',
    }));
    if (ent is! Map) continue;
    final claims = ((ent['entities'] as Map?)?[id] as Map?)?['claims'] as Map?;
    final p18 = claims?['P18'];
    if (p18 is! List || p18.isEmpty) continue;
    final file = (((p18.first as Map)['mainsnak'] as Map?)?['datavalue'] as Map?)?['value']?.toString() ?? '';
    if (file.isEmpty || _badImage(file)) continue;
    return _Img(
      'https://commons.wikimedia.org/wiki/Special:FilePath/${Uri.encodeComponent(file)}?width=1200',
      'wikidata', 'https://www.wikidata.org/wiki/$id', '$label · Wikidata / Wikimedia Commons', 0.75);
  }
  return null;
}

Future<_Img?> _commons(HttpClient c, String itemTitle, String query) async {
  final data = await _getJson(c, Uri.https('commons.wikimedia.org', '/w/api.php', {
    'action': 'query', 'generator': 'search', 'gsrsearch': query, 'gsrnamespace': '6',
    'gsrlimit': '10', 'prop': 'imageinfo', 'iiprop': 'url|mime', 'iiurlwidth': '1200',
    'format': 'json', 'formatversion': '2',
  }));
  if (data is! Map) return null;
  final pages = (data['query'] as Map?)?['pages'];
  if (pages is! List) return null;
  final tokens = _tokens(itemTitle);
  if (tokens.isEmpty) return null;
  final sorted = pages.whereType<Map>().toList()
    ..sort((x, y) => ((x['index'] as num?) ?? 99).compareTo((y['index'] as num?) ?? 99));
  for (final p in sorted) {
    final info = (p['imageinfo'] is List && (p['imageinfo'] as List).isNotEmpty)
        ? (p['imageinfo'] as List).first as Map
        : null;
    if (info == null) continue;
    final mime = info['mime']?.toString() ?? '';
    if (!(mime == 'image/jpeg' || mime == 'image/png' || mime == 'image/webp')) continue;
    final fileTitle = _norm(p['title']?.toString() ?? '');
    if (!tokens.every(fileTitle.contains)) continue;
    final url = (info['thumburl'] ?? info['url'])?.toString() ?? '';
    if (!url.startsWith('https://')) continue;
    return _Img(url, 'wikimedia', info['descriptionurl']?.toString() ?? url,
        'Wikimedia Commons', 0.6);
  }
  return null;
}

Future<_Img?> _resolveGroup(HttpClient c, List<_Entry> group) async {
  group.sort((a, b) => (a.lang == 'en' ? 0 : 1).compareTo(b.lang == 'en' ? 0 : 1));
  final rep = group.first;

  // Title variants: English first, then up to 4 different local-language ones.
  final variants = <MapEntry<String, String>>[MapEntry(rep.lang, rep.title)];
  final seenTitles = <String>{_norm(rep.title)};
  for (final e in group.skip(1)) {
    if (variants.length >= 5) break;
    if (seenTitles.add(_norm(e.title))) variants.add(MapEntry(e.lang, e.title));
  }

  // 2. exact Wikipedia title
  for (final v in variants) {
    final r = await _wikiExact(c, v.key == 'zh' ? 'zh' : v.key, v.value);
    if (r != null) return r;
  }
  // 3. Wikipedia search
  for (final q in <String>['${rep.title} ${rep.city}', rep.title]) {
    final r = await _wikiSearch(c, rep.lang, rep.title, q);
    if (r != null) return r;
  }
  // 4. Wikidata
  for (final v in variants.take(2)) {
    final r = await _wikidata(c, v.key, v.value);
    if (r != null) return r;
  }
  // 5. Commons
  final r5 = await _commons(c, rep.title, '${rep.title} ${rep.city}') ??
      await _commons(c, rep.title, rep.title);
  if (r5 != null) return r5;
  // 6. city photo for places / culture
  if (rep.category == 'place' || rep.category == 'culture') {
    final cityImg = await _wikiExact(c, 'en', rep.city);
    if (cityImg != null) {
      return _Img(cityImg.url, 'city', cityImg.source, '${rep.city} · Wikipedia', 0.5);
    }
  }
  return null;
}

void main() {
  test('prewarm catalog images', () async {
    HttpOverrides.global = null;
    if (_anonKey.isEmpty || _token.length < 16) {
      throw StateError('SUPABASE_ANON_KEY and PREWARM_TOKEN (min 16 chars) are required.');
    }

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20)
      ..userAgent = _ua;
    final auth = {'apikey': _anonKey, 'Authorization': 'Bearer $_anonKey'};

    // Already stored rows.
    final existing = <String, Map>{};
    for (var offset = 0;; offset += 1000) {
      final rows = await _getJson(
        client,
        Uri.parse('$_supabaseUrl/rest/v1/image_resolutions'
            '?select=cache_key,image_url,provider,source_url,attribution,score'
            '&order=cache_key&limit=1000&offset=$offset'),
        headers: auth,
      );
      if (rows is! List) break;
      for (final r in rows.whereType<Map>()) {
        existing[r['cache_key'].toString()] = r;
      }
      if (rows.length < 1000) break;
    }
    // ignore: avoid_print
    print('Already stored in Supabase: ${existing.length}');

    // Catalog, grouped by item id (same place in every language).
    final source = ExploreLocalDataSource();
    final groups = <String, List<_Entry>>{};
    for (final lang in _langs.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty)) {
      for (final c in source.getContents(lang)) {
        final title = c.title.trim();
        if (title.isEmpty) continue;
        final e = _Entry(lang, c.id, title, c.cityName.trim(), c.countryName.trim(), c.category.value);
        final list = groups.putIfAbsent(c.id, () => <_Entry>[]);
        if (!list.any((x) => x.key == e.key)) list.add(e);
      }
    }

    final pending = <Map<String, dynamic>>[];
    final toResolve = <List<_Entry>>[];
    var reused = 0, groupsDone = 0;

    Map<String, dynamic> rowFor(_Entry e, String url, String provider, String? src, String? attr, num score) => {
          'cache_key': e.key, 'title': e.title, 'city': e.city, 'country': e.country,
          'image_url': url, 'provider': provider, 'source_url': src,
          'attribution': attr, 'score': score,
        };

    for (final group in groups.values) {
      final missing = group.where((e) => !existing.containsKey(e.key)).toList();
      if (missing.isEmpty) continue;
      Map? sibling;
      for (final e in group) {
        final row = existing[e.key];
        if (row != null) { sibling = row; break; }
      }
      if (sibling != null) {
        for (final e in missing) {
          pending.add(rowFor(e, sibling['image_url'].toString(), sibling['provider'].toString(),
              sibling['source_url']?.toString(), sibling['attribution']?.toString(),
              (sibling['score'] as num?) ?? 0.5));
          reused++;
        }
      } else {
        toResolve.add(group);
      }
    }
    // ignore: avoid_print
    print('Items: ${groups.length}. Filled from another language: $reused. '
        'Need a real search: ${toResolve.length}');

    var stored = 0;
    var sendFailures = 0;
    Future<void> flush({bool force = false}) async {
      while (pending.length >= 100 || (force && pending.isNotEmpty)) {
        final take = pending.length > 100 ? 100 : pending.length;
        final batch = List<Map<String, dynamic>>.from(pending.take(take));
        pending.removeRange(0, take);
        var ok = false;
        for (var attempt = 0; attempt < 3 && !ok; attempt++) {
          try {
            final req = await client.postUrl(Uri.parse('$_supabaseUrl/functions/v1/store-image-resolutions'));
            req.headers.contentType = ContentType.json;
            req.headers.set('x-prewarm-token', _token);
            req.headers.set('apikey', _anonKey);
            req.headers.set('Authorization', 'Bearer $_anonKey');
            req.add(utf8.encode(jsonEncode({'rows': batch})));
            final res = await req.close().timeout(const Duration(seconds: 60));
            final body = await res.transform(utf8.decoder).join();
            if (res.statusCode == 200) {
              ok = true;
              stored += batch.length;
            } else {
              // ignore: avoid_print
              print('Upload failed (${res.statusCode}): $body');
              if (res.statusCode == 403) throw StateError('Wrong PREWARM_TOKEN');
              await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
            }
          } on StateError {
            rethrow;
          } catch (e) {
            await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
          }
        }
        if (!ok) {
          sendFailures++;
          File('prewarm_unsent_${DateTime.now().millisecondsSinceEpoch}.json')
              .writeAsStringSync(jsonEncode(batch));
        }
      }
    }

    await flush();

    final missing = <String>[];
    final byProvider = <String, int>{};
    var next = 0;
    final started = DateTime.now();

    Future<void> worker() async {
      while (true) {
        final i = next++;
        if (i >= toResolve.length) return;
        final group = toResolve[i];
        final img = await _resolveGroup(client, group);
        final first = group.first;
        if (img == null) {
          missing.add('NO IMAGE | ${first.title} | ${first.city} | ${first.country} | ${first.category}');
        } else {
          byProvider[img.provider] = (byProvider[img.provider] ?? 0) + 1;
          for (final e in group) {
            if (existing.containsKey(e.key)) continue;
            pending.add(rowFor(e, img.url, img.provider, img.source, img.attribution, img.score));
          }
          await flush();
        }
        groupsDone++;
        if (groupsDone % 25 == 0 || groupsDone == toResolve.length) {
          final mins = DateTime.now().difference(started).inSeconds / 60;
          // ignore: avoid_print
          print('[$groupsDone/${toResolve.length}] found: ${groupsDone - missing.length}, '
              'not found: ${missing.length}  $byProvider  (${mins.toStringAsFixed(1)} min)');
        }
      }
    }

    await Future.wait(List.generate(_workers, (_) => worker()));
    await flush(force: true);
    client.close(force: true);

    File('prewarm_missing.txt').writeAsStringSync(missing.join('\n'));
    // ignore: avoid_print
    print('DONE. Stored rows: $stored (reused $reused). Items still without an image: '
        '${missing.length} (see prewarm_missing.txt). Upload failures: $sendFailures');
  }, timeout: Timeout.none);
}
