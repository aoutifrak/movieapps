#!/usr/bin/env python3
"""Dependency-free validator for the public GitHub-only runtime config."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
EXPECTED = {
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
RAW_CATALOG = re.compile(r"^https://raw\.githubusercontent\.com/aoutifrak/movieapps/main/movie-app-config/catalog/[^/]+\.json$")
AD_KEYS = {"ads_enabled", "primary_network", "meta_mediation_enabled", "test_mode", "admob", "meta", "frequency", "fallback"}
ADMOB_KEYS = {"android_app_id", "banner_home", "banner_details", "interstitial_main", "native_list", "rewarded_optional"}
PLACEMENT_KEYS = ("android_app_id", "banner_home", "banner_details", "interstitial_main", "native_list", "rewarded_optional")


def fail(message: str) -> None:
    raise SystemExit(f"ERROR: {message}")


def require_map(value, label: str) -> dict:
    if not isinstance(value, dict):
        fail(f"{label} must be an object")
    return value


def validate_ads(slug: str, entry: dict) -> None:
    if set(AD_KEYS) - set(entry):
        fail(f"{slug} is missing ads fields: {sorted(AD_KEYS - set(entry))}")
    admob = require_map(entry["admob"], f"{slug}.admob")
    if set(admob) != ADMOB_KEYS:
        fail(f"{slug}.admob must contain exactly {sorted(ADMOB_KEYS)}")
    require_map(entry["meta"], f"{slug}.meta")
    require_map(entry["frequency"], f"{slug}.frequency")
    require_map(entry["fallback"], f"{slug}.fallback")
    if entry["ads_enabled"] is not False or entry["test_mode"] is not False:
        fail(f"{slug} must remain ads-disabled and non-test until verified IDs exist")
    ids = []
    for key in PLACEMENT_KEYS:
        value = admob[key]
        if not isinstance(value, str):
            fail(f"{slug}.admob.{key} must be a string")
        if value:
            ids.append((f"{slug}.admob.{key}", value))
    meta = entry["meta"]
    if not isinstance(meta.get("placement_id"), str):
        fail(f"{slug}.meta.placement_id must be a string")
    if meta["placement_id"]:
        ids.append((f"{slug}.meta.placement_id", meta["placement_id"]))
    return ids


def main() -> None:
    try:
        config = json.loads((ROOT / "config.json").read_text(encoding="utf-8"))
        schema = json.loads((ROOT / "schema.json").read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(str(exc))
    if schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
        fail("schema.json is not JSON Schema 2020-12")
    if config.get("schema_version") != 2 or not isinstance(config.get("config_version"), int):
        fail("schema_version/config_version are invalid")
    if set(config.get("apps", {})) != set(EXPECTED):
        fail("apps must contain exactly the 11 supported stable slugs")
    catalog = require_map(config.get("catalog"), "catalog")
    if catalog.get("version") != 1:
        fail("catalog version must be 1")
    for key in ("movies_url", "series_url", "genres_url"):
        if not isinstance(catalog.get(key), str) or not RAW_CATALOG.fullmatch(catalog[key]):
            fail(f"catalog.{key} must be a project raw GitHub catalog URL")
    defaults = require_map(config.get("defaults"), "defaults")
    if defaults.get("features") != {"movies_enabled": True, "series_enabled": True}:
        fail("safe defaults must keep movies and series enabled")
    if defaults.get("ads_enabled") is not False or defaults.get("test_mode") is not False:
        fail("public defaults must keep ads disabled")
    all_ids = {}
    for slug, package in EXPECTED.items():
        entry = require_map(config["apps"].get(slug), f"apps.{slug}")
        if entry.get("package") != package:
            fail(f"{slug}.package must be {package}")
        for label, value in validate_ads(slug, entry):
            if value in all_ids:
                fail(f"duplicate non-empty ad ID {value!r}: {label} and {all_ids[value]}")
            all_ids[value] = label
    print(f"OK: validated config v{config['config_version']} for {len(EXPECTED)} apps; catalog v{catalog['version']}; unique non-empty IDs={len(all_ids)}")


if __name__ == "__main__":
    main()
