import csv, io, os, tempfile, unittest
import verify_with_wikidata as v


def entity(label, lat, lng, precision=1e-05, image=None):
    claims = {"P625": [{"mainsnak": {"datavalue": {"value": {"latitude": lat, "longitude": lng, "precision": precision}}}}]}
    if image:
        claims["P18"] = [{"mainsnak": {"datavalue": {"value": image}}}]
    return {"labels": {"en": {"value": label}}, "claims": claims}


class FakeApi:
    """Stands in for wikidata.org so the logic is testable offline."""
    def __init__(self, search, entities):
        self.search, self.entities = search, entities
        self.calls = 0

    def __call__(self, url, user_agent):
        self.calls += 1
        if "wbsearchentities" in url:
            return {"search": [{"id": q} for q in self.search]}
        ids = url.split("ids=")[1].split("&")[0].replace("%7C", "|").split("|")
        return {"entities": {q: self.entities[q] for q in ids if q in self.entities}}


ROW = {"id": "x1", "title": "Belém Tower", "city": "Lisbon", "country": "PT", "lat": "38.7223", "lng": "-9.1333"}


class Tests(unittest.TestCase):
    def test_haversine_known_distance(self):
        # Lisbon centre to Belém Tower is ~7-8 km (the audit's headline example)
        self.assertAlmostEqual(v.haversine_km((38.7223, -9.1333), (38.6916, -9.2160)), 7.9, delta=0.4)

    def test_parse_entity_and_missing_coordinates(self):
        info = v.parse_entity(entity("Belém Tower", 38.6916, -9.2160, image="Torre_de_Belem.jpg"))
        self.assertEqual((info["lat"], info["lng"], info["image"]), (38.6916, -9.2160, "Torre_de_Belem.jpg"))
        self.assertIsNone(v.parse_entity({"labels": {}, "claims": {}}))

    def test_picks_candidate_nearest_the_catalog_pin(self):
        # two items with the same name: a tower in Lisbon and a namesake in Brazil
        api = FakeApi(["Q_BR", "Q_PT"], {
            "Q_BR": entity("Belém Tower", -1.4558, -48.5039),
            "Q_PT": entity("Belém Tower", 38.6916, -9.2160),
        })
        out = v.reconcile_row(ROW, "ua", api)
        self.assertEqual(out["wd_qid"], "Q_PT")
        self.assertEqual(out["confidence"], "high")
        self.assertEqual(out["precision_class"], "exact_candidate")

    def test_far_match_needs_review_and_very_far_is_none(self):
        near_but_30km = FakeApi(["Q1"], {"Q1": entity("Belém Tower", 38.95, -9.45)})
        self.assertEqual(v.reconcile_row(ROW, "ua", near_but_30km)["confidence"], "review")
        very_far = FakeApi(["Q1"], {"Q1": entity("Belém Tower", 48.85, 2.35)})
        self.assertEqual(v.reconcile_row(ROW, "ua", very_far)["confidence"], "none")

    def test_label_mismatch_downgrades_to_review(self):
        api = FakeApi(["Q1"], {"Q1": entity("Totally Different Place", 38.69, -9.21)})
        self.assertEqual(v.reconcile_row(ROW, "ua", api)["confidence"], "review")

    def test_accents_and_case_are_ignored_in_label_match(self):
        self.assertTrue(v.labels_match("Anıtkabir", "Anitkabir"))
        self.assertTrue(v.labels_match("belém tower", "Belem Tower"))
        self.assertFalse(v.labels_match("Louvre", "Eiffel Tower"))

    def test_coarse_precision_is_not_exact(self):
        api = FakeApi(["Q1"], {"Q1": entity("Belém Tower", 38.69, -9.21, precision=0.01)})
        self.assertEqual(v.reconcile_row(ROW, "ua", api)["precision_class"], "area")

    def test_no_search_hits_or_no_coordinates(self):
        self.assertEqual(v.reconcile_row(ROW, "ua", FakeApi([], {}))["confidence"], "none")
        no_p625 = FakeApi(["Q1"], {"Q1": {"labels": {"en": {"value": "Belém Tower"}}, "claims": {}}})
        self.assertEqual(v.reconcile_row(ROW, "ua", no_p625)["confidence"], "none")

    def test_run_writes_csv_and_survives_one_failing_row(self):
        good = FakeApi(["Q1"], {"Q1": entity("Belém Tower", 38.6916, -9.2160)})
        calls = {"n": 0}

        def flaky(url, ua):
            calls["n"] += 1
            if calls["n"] == 1:   # first row's search blows up
                raise OSError("network down")
            return good(url, ua)

        with tempfile.TemporaryDirectory() as d:
            src, dst = os.path.join(d, "in.csv"), os.path.join(d, "out.csv")
            with open(src, "w", newline="", encoding="utf-8") as h:
                w = csv.DictWriter(h, fieldnames=list(ROW)); w.writeheader()
                w.writerow(ROW); w.writerow({**ROW, "id": "x2"})
            counts = v.run(src, dst, "ua", delay=0, fetch=flaky, sleep=lambda s: None)
            rows = list(csv.DictReader(open(dst, encoding="utf-8")))
        self.assertEqual(len(rows), 1)          # failed row skipped, finished row kept
        self.assertEqual(rows[0]["id"], "x2")
        self.assertEqual(counts["high"], 1)


if __name__ == "__main__":
    unittest.main()
