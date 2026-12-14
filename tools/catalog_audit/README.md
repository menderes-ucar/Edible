# Catalog audit tools

1. `audit_catalog.py` (offline) - measures the bundled catalog: sizes, template shape, shared placeholder
   images, coordinate clustering, precision tags, test copy. Re-run it after every content change.
2. `verify_with_wikidata.py` (needs internet) - proposes real coordinates + Commons image names for every
   `place`, using Wikidata. Output is a CSV for HUMAN review; it never edits the app.
3. `test_verify_with_wikidata.py` - offline unit tests (`python -m unittest`).

Workflow
    python tools/catalog_audit/audit_catalog.py lib/features/explore/data/datasources --export-places places.csv
    python tools/catalog_audit/verify_with_wikidata.py places.csv proposals.csv --user-agent "Edible/1.0 (you@example.com)"
Then open proposals.csv: rows with confidence=high and precision_class=exact_candidate are good candidates to
set `coordinatePrecision: 'exact'` with the proposed coordinates. Spot-check on a map first.
