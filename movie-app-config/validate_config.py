#!/usr/bin/env python3
"""Dependency-free contract validator for movie-app-config/config.json."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CONFIG_PATH = ROOT / "config.json"
SCHEMA_PATH = ROOT / "schema.json"
EXPECTED = {
    "hianime": "hianime",
    "9anime": "nineanime",
    "kisskh": "kisskh",
    "aniwatch": "aniwatch",
    "flixbaba": "flixbaba",
    "mangabuddy": "mangabuddy",
    "mangago": "mangago",
    "goojara": "goojara",
    "hdhub4u": "hdhub4u",
    "animekai": "animekai",
    "aniverse": "aniverse",
}
REQUIRED_ADS = (
    "ads_enabled", "primary_network", "meta_mediation_enabled", "test_mode",
    "admob", "meta", "frequency", "fallback",
)
REQUIRED_ADMOB = (
    "android_app_id", "banner_home", "banner_details", "interstitial_main",
    "native_list", "rewarded_optional",
)


def fail(message: str) -> None:
    raise SystemExit(f"ERROR: {message}")


def main() -> None:
    try:
        config = json.loads(CONFIG_PATH.read_text(encoding="utf-8"))
        schema = json.loads(SCHEMA_PATH.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(str(exc))
    if schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
        fail("schema.json is not a JSON Schema 2020-12 document")
    if config.get("schema_version") != 1 or not isinstance(config.get("config_version"), int):
        fail("schema_version/config_version are invalid")
    if set(config.get("apps", {})) != set(EXPECTED):
        fail("apps must contain exactly the 11 supported stable slugs")
    defaults = config.get("defaults")
    if not isinstance(defaults, dict):
        fail("defaults must be an object")
    for key in REQUIRED_ADS + ("features", "tmdb"):
        if key not in defaults:
            fail(f"defaults missing {key}")
    if defaults["ads_enabled"] and not defaults["test_mode"]:
        fail("production defaults cannot enable ads without verified IDs")
    if defaults["features"] != {"movies_enabled": True, "series_enabled": True}:
        fail("safe defaults must keep movies and series enabled")
    if defaults["tmdb"].get("api_key") != "" or defaults["tmdb"].get("use_direct_api") is not False:
        fail("public defaults must have a blank TMDB key and direct mode disabled")
    if set(defaults["admob"]) != set(REQUIRED_ADMOB):
        fail("defaults.admob has an unexpected shape")
    for slug, package in EXPECTED.items():
        entry = config["apps"][slug]
        if entry.get("package") != package:
            fail(f"{slug}.package must be {package}")
        for section in ("admob", "meta", "frequency", "fallback", "features", "tmdb"):
            if section in entry and not isinstance(entry[section], dict):
                fail(f"{slug}.{section} must be an object")
        if entry.get("tmdb", {}).get("api_key", "") and not entry["tmdb"].get("use_direct_api", False):
            print(f"WARNING: {slug} has a key but direct mode is disabled")
    raw = CONFIG_PATH.read_text(encoding="utf-8")
    if re.search(r"ca-app-pub-(?!3940256099942544)", raw):
        print("WARNING: production-shaped ad IDs found; verify before publishing")
    print(f"OK: validated schema v{config['schema_version']} config v{config['config_version']} for {len(EXPECTED)} apps")


if __name__ == "__main__":
    main()
