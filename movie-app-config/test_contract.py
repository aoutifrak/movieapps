#!/usr/bin/env python3
"""Contract tests for GitHub config, direct TMDB, watch settings, and ads isolation."""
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

    def test_direct_tmdb_contract_without_printing_key(self):
        tmdb = self.config["tmdb"]
        self.assertEqual(set(tmdb), {"api_key", "api_base_url", "direct_mode_enabled"})
        self.assertEqual(tmdb["api_base_url"], "https://api.themoviedb.org/3")
        self.assertTrue(tmdb["direct_mode_enabled"])
        self.assertIsInstance(tmdb["api_key"], str)
        # The public key may be absent in a local checkout, but the runtime must fail closed.
        self.assertEqual(tmdb["api_key"].strip(), tmdb["api_key"])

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

    def test_features_and_watch_are_authoritative_and_fail_closed(self):
        defaults = self.config["defaults"]
        self.assertEqual(defaults["features"], {"movies_enabled": True, "series_enabled": True})
        self.assertEqual(set(defaults["watch"]), {"movies_enabled", "series_enabled", "base_url"})
        self.assertFalse(defaults["watch"]["movies_enabled"])
        self.assertFalse(defaults["watch"]["series_enabled"])
        self.assertEqual(defaults["watch"]["base_url"], "")

    def test_static_catalog_is_fixture_only(self):
        self.assertTrue((ROOT / "catalog/movies.v1.json").exists())
        self.assertTrue((ROOT / "catalog/series.v1.json").exists())
        self.assertNotIn("catalog", self.config)

    def test_forbidden_backend_and_secret_paths_absent_from_runtime_config(self):
        text = "\n".join((ROOT / name).read_text() for name in ("config.json", "schema.json", "README.md", "validate_config.py"))
        for forbidden in ("3iskk", "vercel", "APP_API_SECRET"):
            self.assertNotIn(forbidden.lower(), text.lower())

    def test_validators(self):
        config_result = subprocess.run(["python3", str(ROOT / "validate_config.py")], capture_output=True, text=True)
        key = self.config["tmdb"]["api_key"].strip()
        if key:
            self.assertEqual(config_result.returncode, 0, config_result.stdout + config_result.stderr)
            self.assertIn("api_key_present=True", config_result.stdout)
        else:
            self.assertNotEqual(config_result.returncode, 0)
            self.assertIn("tmdb.api_key is missing", config_result.stderr)
        catalog_result = subprocess.run(["python3", str(ROOT / "validate_catalog.py")], capture_output=True, text=True)
        self.assertEqual(catalog_result.returncode, 0, catalog_result.stdout + catalog_result.stderr)


if __name__ == "__main__":
    unittest.main()
