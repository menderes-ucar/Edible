#!/usr/bin/env python3
"""Propose verified coordinates for catalog places using Wikidata (CC0).

The audit shows catalog pins are city-area approximations (often several km off).
This tool reconciles each *place* with a Wikidata item and proposes its real
coordinate (property P625) and Commons image (P18). It NEVER edits the app: it
writes a CSV that a human reviews, then applies.

Usage (needs internet):
    python tools/catalog_audit/audit_catalog.py lib/features/explore/data/datasources --export-places places.csv
    python tools/catalog_audit/verify_with_wikidata.py places.csv proposals.csv

Output columns:
    id,title,city,country,catalog_lat,catalog_lng,wd_qid,wd_label,wd_lat,wd_lng,
    distance_km,confidence,precision_class,commons_image
confidence:
    high    nearest Wikidata match is within 15 km of the catalog pin AND the label matches
    review  a match exists but is 15-60 km away, or the label differs
    none    no usable match (not a single P625 hit within 60 km)
precision_class:
    exact_candidate  Wikidata coordinate precision <= 0.001 degree (~100 m)
    area             coarser than that (e.g. a district centroid): do NOT mark 'exact'

Always spot-check 'high' rows on a map before marking an item `coordinatePrecision: exact`.
Wikidata's API etiquette: identify yourself via --user-agent and keep the default delay.
"""
import argparse
import csv
import json
import math
import re
import sys
import time
import unicodedata
import urllib.parse
import urllib.request

API = "https://www.wikidata.org/w/api.php"
HIGH_KM = 15.0
MAX_KM = 60.0
EXACT_PRECISION = 0.001


def haversine_km(a, b):
    r = 6371.0
    p1, p2 = math.radians(a[0]), math.radians(b[0])
    dp, dl = p2 - p1, math.radians(b[1] - a[1])
    h = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(h))


# Letters that Unicode decomposition does not reduce to ASCII (Turkish dotless i
# matters: the catalog is mostly Türkiye, e.g. "Anıtkabir" vs "Anitkabir").
_FOLD = {ord("ı"): "i", ord("İ"): "i", ord("ß"): "ss", ord("ø"): "o", ord("Ø"): "o",
         ord("ł"): "l", ord("Ł"): "l", ord("đ"): "d", ord("Đ"): "d", ord("æ"): "ae", ord("œ"): "oe"}


def normalize(text):
    text = unicodedata.normalize("NFKD", (text or "").translate(_FOLD))
    text = "".join(c for c in text if not unicodedata.combining(c))
    return re.sub(r"[^a-z0-9 ]+", " ", text.lower()).strip()


def labels_match(a, b):
    na, nb = normalize(a), normalize(b)
    return bool(na) and bool(nb) and (na == nb or na in nb or nb in na)


def fetch_json(url, user_agent):
    request = urllib.request.Request(url, headers={"User-Agent": user_agent})
    with urllib.request.urlopen(request, timeout=30) as response:
        return json.loads(response.read().decode("utf-8"))


def search_qids(title, user_agent, fetch=fetch_json, limit=7):
    query = urllib.parse.urlencode(
        {
            "action": "wbsearchentities",
            "search": title,
            "language": "en",
            "type": "item",
            "limit": limit,
            "format": "json",
        }
    )
    data = fetch(f"{API}?{query}", user_agent)
    return [hit["id"] for hit in data.get("search", []) if "id" in hit]


def fetch_entities(qids, user_agent, fetch=fetch_json):
    if not qids:
        return {}
    query = urllib.parse.urlencode(
        {
            "action": "wbgetentities",
            "ids": "|".join(qids),
            "props": "claims|labels",
            "languages": "en",
            "format": "json",
        }
    )
    return fetch(f"{API}?{query}", user_agent).get("entities", {})


def parse_entity(entity):
    """Returns dict(label, lat, lng, precision, image) or None when no P625."""
    claims = entity.get("claims", {})
    coord = None
    for claim in claims.get("P625", []):
        value = claim.get("mainsnak", {}).get("datavalue", {}).get("value")
        if isinstance(value, dict) and "latitude" in value and "longitude" in value:
            coord = value
            break
    if coord is None:
        return None
    image = None
    for claim in claims.get("P18", []):
        value = claim.get("mainsnak", {}).get("datavalue", {}).get("value")
        if isinstance(value, str):
            image = value
            break
    return {
        "label": entity.get("labels", {}).get("en", {}).get("value", ""),
        "lat": float(coord["latitude"]),
        "lng": float(coord["longitude"]),
        "precision": coord.get("precision"),
        "image": image,
    }


def pick_best(candidates, lat, lng, title):
    """Closest candidate to the catalog pin; label match breaks ties."""
    best = None
    for qid, info in candidates.items():
        distance = haversine_km((lat, lng), (info["lat"], info["lng"]))
        score = (distance, 0 if labels_match(title, info["label"]) else 1)
        if best is None or score < best[0]:
            best = (score, qid, info, distance)
    if best is None:
        return None
    _, qid, info, distance = best
    return qid, info, distance


def classify(distance, label_ok):
    if distance > MAX_KM:
        return "none"
    if distance <= HIGH_KM and label_ok:
        return "high"
    return "review"


def precision_class(precision):
    if isinstance(precision, (int, float)) and 0 < precision <= EXACT_PRECISION:
        return "exact_candidate"
    return "area"


def reconcile_row(row, user_agent, fetch=fetch_json):
    lat, lng = float(row["lat"]), float(row["lng"])
    qids = search_qids(row["title"], user_agent, fetch)
    entities = fetch_entities(qids, user_agent, fetch)
    candidates = {}
    for qid, entity in entities.items():
        parsed = parse_entity(entity)
        if parsed:
            candidates[qid] = parsed
    best = pick_best(candidates, lat, lng, row["title"])
    base = {
        "id": row["id"], "title": row["title"], "city": row["city"], "country": row["country"],
        "catalog_lat": lat, "catalog_lng": lng,
    }
    if best is None:
        return {**base, "wd_qid": "", "wd_label": "", "wd_lat": "", "wd_lng": "",
                "distance_km": "", "confidence": "none", "precision_class": "", "commons_image": ""}
    qid, info, distance = best
    label_ok = labels_match(row["title"], info["label"])
    return {
        **base,
        "wd_qid": qid, "wd_label": info["label"],
        "wd_lat": round(info["lat"], 6), "wd_lng": round(info["lng"], 6),
        "distance_km": round(distance, 2),
        "confidence": classify(distance, label_ok),
        "precision_class": precision_class(info["precision"]),
        "commons_image": info["image"] or "",
    }


FIELDS = ["id", "title", "city", "country", "catalog_lat", "catalog_lng", "wd_qid", "wd_label",
          "wd_lat", "wd_lng", "distance_km", "confidence", "precision_class", "commons_image"]


def run(input_csv, output_csv, user_agent, delay=0.25, fetch=fetch_json, sleep=time.sleep):
    with open(input_csv, newline="", encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    counts = {"high": 0, "review": 0, "none": 0}
    with open(output_csv, "w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        for index, row in enumerate(rows, 1):
            try:
                result = reconcile_row(row, user_agent, fetch)
            except Exception as error:  # network hiccup must not lose finished rows
                print(f"[{index}/{len(rows)}] {row['title']}: {error}", file=sys.stderr)
                continue
            counts[result["confidence"]] += 1
            writer.writerow(result)
            handle.flush()
            sleep(delay)
    print(f"Done: {counts} -> {output_csv}")
    return counts


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("input_csv")
    parser.add_argument("output_csv")
    parser.add_argument("--user-agent", default="EdibleCatalogAudit/1.0 (set-your-contact-email)")
    parser.add_argument("--delay", type=float, default=0.25)
    args = parser.parse_args(argv)
    run(args.input_csv, args.output_csv, args.user_agent, args.delay)
    return 0


if __name__ == "__main__":
    sys.exit(main())
