#!/usr/bin/env python3
"""Offline audit of the bundled Explore catalogs.

Usage (from the project root):
    python tools/catalog_audit/audit_catalog.py lib/features/explore/data/datasources
    python tools/catalog_audit/audit_catalog.py <dir> --export-places places.csv

What it reports (no network needed):
  * size per country / city / category and whether every city has the same shape
  * how many distinct cover images are shared by how many items (placeholders)
  * how tightly items cluster around their city centre (synthetic coordinates)
  * coordinatePrecision tags (only 'exact' items can be trusted for check-in/routes)
  * strings that look like test / placeholder copy shipped to users

--export-places writes the 'place' items as CSV, the input of verify_with_wikidata.py.
"""
import argparse
import collections
import csv
import glob
import math
import os
import re
import sys

ITEM_RE = re.compile(r"_?[A-Za-z]*CatalogItem\(\s*\n(.*?)\n\s*\),", re.S)
# TODO/FIXME must be upper-case words ("toDouble" is not a TODO)
SUSPECT_UPPER = re.compile(r"\b(TODO|FIXME)\b")
SOFT_COPY = re.compile(
    r"(Starter content|prepared to test|placeholder|lorem ipsum|test dataset)", re.I
)


def haversine_km(a, b):
    r = 6371.0
    p1, p2 = math.radians(a[0]), math.radians(b[0])
    dp, dl = p2 - p1, math.radians(b[1] - a[1])
    h = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(h))


def parse_items(directory):
    items = []
    for path in sorted(glob.glob(os.path.join(directory, "*.dart"))):
        text = open(path, encoding="utf-8").read().replace("\r", "")
        for m in ITEM_RE.finditer(text):
            block = m.group(1)

            def s(key):
                found = re.search(key + r":\s*'((?:[^'\\]|\\.)*)'", block)
                return found.group(1) if found else None

            def n(key):
                found = re.search(key + r":\s*(-?\d+\.?\d*)", block)
                return float(found.group(1)) if found else None

            cat = re.search(r"category:\s*ExploreCategory\.(\w+)", block)
            if not s("id") or n("latitude") is None:
                continue
            items.append(
                {
                    "file": os.path.basename(path),
                    "id": s("id"),
                    "country": s("countryCode"),
                    "city": s("cityName"),
                    "category": cat.group(1) if cat else None,
                    "title": s("title"),
                    "lat": n("latitude"),
                    "lng": n("longitude"),
                    "image": s("coverImageUrl"),
                }
            )
    return items


def precision_tags(directory):
    tags = collections.Counter()
    for path in glob.glob(os.path.join(directory, "*.dart")):
        text = open(path, encoding="utf-8").read()
        tags.update(re.findall(r"coordinatePrecision:\s*'([^']*)'", text))
    return tags


def suspect_strings(directory):
    hits = []
    for path in sorted(glob.glob(os.path.join(directory, "*.dart"))):
        for i, line in enumerate(open(path, encoding="utf-8"), 1):
            stripped = line.strip()
            if stripped.startswith("//"):
                continue  # comments are not shipped to users
            # only text inside string literals can reach users
            literals = re.findall(r"'(?:[^'\\]|\\.)*'|\"(?:[^\"\\]|\\.)*\"", line)
            soft = any(SOFT_COPY.search(lit) for lit in literals)
            if soft or SUSPECT_UPPER.search(line):
                hits.append((os.path.basename(path), i, stripped[:110]))
    return hits


def report(directory):
    items = parse_items(directory)
    out = []
    out.append(f"Items parsed: {len(items)}")
    if not items:
        return "\n".join(out), items

    cats = collections.Counter(i["category"] for i in items)
    out.append(f"By category: {dict(cats)}")
    countries = {i["country"] for i in items}
    cities = {(i["country"], i["city"]) for i in items}
    out.append(f"Countries: {len(countries)}  Cities: {len(cities)}")

    shapes = collections.Counter()
    per_city = collections.defaultdict(collections.Counter)
    for i in items:
        per_city[(i["country"], i["city"])][i["category"]] += 1
    for counter in per_city.values():
        shapes[tuple(sorted(counter.items()))] += 1
    top_shape, top_count = shapes.most_common(1)[0]
    out.append(
        f"Cities sharing the exact same category mix: {top_count}/{len(per_city)} "
        f"({dict(top_shape)}) -> likely template-generated, not curated per city"
    )

    images = collections.Counter(i["image"] for i in items)
    out.append(f"Distinct cover images: {len(images)} for {len(items)} items")
    for url, count in images.most_common(5):
        out.append(f"   x{count}  {str(url)[:90]}")

    by_city = collections.defaultdict(list)
    for i in items:
        by_city[(i["country"], i["city"])].append((i["lat"], i["lng"]))
    spreads = []
    for pts in by_city.values():
        c = (sum(p[0] for p in pts) / len(pts), sum(p[1] for p in pts) / len(pts))
        spreads.append(max(haversine_km(p, c) for p in pts))
    spreads.sort()
    out.append(
        f"Max distance of any item from its city centroid: median {spreads[len(spreads)//2]:.2f} km, "
        f"max {spreads[-1]:.2f} km (real city landmarks are routinely 5-15 km apart)"
    )

    tags = precision_tags(directory)
    out.append(f"coordinatePrecision tags: {dict(tags)}  ('exact' is the only trustworthy one)")

    non_geo = sum(1 for i in items if i["category"] in ("food", "drink", "snack", "fruit", "culture"))
    out.append(
        f"Items whose category is not a physical place (food/drink/snack/fruit/culture): {non_geo}/{len(items)}; "
        "their pins cannot be 'correct' unless they point to a real venue"
    )

    suspects = suspect_strings(directory)
    out.append(f"Lines that look like test/placeholder copy: {len(suspects)}")
    for f, line_no, text in suspects[:8]:
        out.append(f"   {f}:{line_no}  {text}")
    return "\n".join(out), items


def export_places(items, path):
    with open(path, "w", newline="", encoding="utf-8") as handle:
        writer = csv.writer(handle)
        writer.writerow(["id", "title", "city", "country", "category", "lat", "lng"])
        count = 0
        for i in items:
            if i["category"] == "place":
                writer.writerow([i["id"], i["title"], i["city"], i["country"], i["category"], i["lat"], i["lng"]])
                count += 1
    return count


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("directory")
    parser.add_argument("--export-places", metavar="CSV")
    args = parser.parse_args(argv)
    text, items = report(args.directory)
    print(text)
    if args.export_places:
        print(f"\nExported {export_places(items, args.export_places)} place rows to {args.export_places}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
