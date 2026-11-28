#!/usr/bin/env python3
"""Contract tests for the versioned GitHub-only config and catalog."""
from __future__ import annotations

import json
import subprocess
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent
EXPECTED_SLUGS = {"hianime", "9anime", "kisskh", "aniwatch", "flixbaba", "mangabuddy", "mangago", "goojara", "hdhub4u", "animekai", "aniverse"}
EXPECTED_PACKAGES = {
    "hianime": "com.hianime.watchtvanime",
    "9anime": "com.nineanime.animeonlinewatch",
    "kisskh": "com.kisskh.asiandrama",
    "aniwatch": "com.aniwatch.animestreaming",
    "flixbaba": "com.flixbaba.moviestv",
    "mangabuddy": "com.mangabuddy.readmanga",
    "mangago": "com.mangago.mangareader",
    "goojara": "com.goojara.moviesseries",
    "hdhub4u": "com.hdhub4u.movieshd",
    "animekai": "com.animekai.watchanime",
    "aniverse": "ytf.youcine_tv.free",
}


class RuntimeContractTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.config = json.loads((ROOT / "config.json").read_text())
        cls.movies = json.loads((ROOT / "catalog/movies.v1.json").read_text())["items"]
        cls.series = json.loads((ROOT / "catalog/series.v1.json").read_text())["items"]

    def test_all_apps_have_independent_ads_blocks(self):
        self.assertEqual(set(self.config["apps"]), EXPECTED_SLUGS)
        self.assertEqual(
            {slug: app["package"] for slug, app in self.config["apps"].items()},
            EXPECTED_PACKAGES,
        )
        required = {"ads_enabled", "primary_network", "meta_mediation_enabled", "test_mode", "admob", "meta", "frequency", "fallback"}
        ids = []
        for slug, app in self.config["apps"].items():
            self.assertTrue(required <= app.keys(), slug)
            self.assertFalse(app["ads_enabled"])
            self.assertFalse(app["test_mode"])
            self.assertEqual(set(app["admob"]), {"android_app_id", "banner_home", "banner_details", "interstitial_main", "native_list", "rewarded_optional"})
            ids.extend(v for v in app["admob"].values() if v)
            if app["meta"]["placement_id"]:
                ids.append(app["meta"]["placement_id"])
        self.assertEqual(len(ids), len(set(ids)))

    def test_catalog_local_operations(self):
        self.assertEqual(len(self.movies), 6)
        self.assertEqual(len(self.series), 6)
        popular = [item for item in self.movies if "popular" in item["categories"]]
        self.assertGreaterEqual(len(popular), 1)
        page = popular[:2]
        self.assertEqual([item["id"] for item in page], [1001, 1002])
        detail = next(item for item in self.movies if item["id"] == 1001)
        self.assertTrue(detail["credits"]["cast"])
        self.assertTrue(detail["videos"])
        self.assertEqual(detail["recommendation_ids"], [1002, 1003])

    def test_forbidden_catalog_hosts_absent(self):
        text = "\n".join((ROOT / name).read_text() for name in ("config.json", "catalog/movies.v1.json", "catalog/series.v1.json", "catalog/genres.v1.json"))
        for forbidden in ("3iskk", "vercel", "themoviedb.org", "image.tmdb.org"):
            self.assertNotIn(forbidden, text.lower())

    def test_validators_pass(self):
        for script in ("validate_config.py", "validate_catalog.py"):
            result = subprocess.run(["python3", str(ROOT / script)], capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)


if __name__ == "__main__":
    unittest.main()
