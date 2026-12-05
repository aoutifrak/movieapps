#!/usr/bin/env python3
"""Dependency-free validator for the public GitHub config and direct TMDB contract."""
from __future__ import annotations

import json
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
    "appdrama": "com.a3iskk.appdrama",
    "hdhub4u": "com.hdhub4u.movieshd",
    "filmyfly": "com.filmyfly.appflix",
    "animekai": "com.animekai.watchanime",
    "aniverse": "ytf.youcine_tv.free",
    "filmyzilla": "com.filmyzilla.dramaapp",
}
AD_KEYS = {"ads_enabled", "primary_network", "meta_mediation_enabled", "test_mode", "admob", "meta", "frequency", "fallback"}
ADMOB_KEYS = {"android_app_id", "banner_home", "banner_details", "interstitial_main", "native_list", "rewarded_optional"}
PLACEMENT_KEYS = tuple(ADMOB_KEYS)
TMDB_BASE_URL = "https://api.themoviedb.org/3"


def fail(message: str) -> None:
    raise SystemExit(f"ERROR: {message}")


def require_map(value, label: str) -> dict:
    if not isinstance(value, dict):
        fail(f"{label} must be an object")
    return value


def validate_ads(slug: str, entry: dict) -> list[tuple[str, str]]:
    if set(AD_KEYS) - set(entry):
        fail(f"{slug} is missing ads fields: {sorted(AD_KEYS - set(entry))}")
    admob = require_map(entry["admob"], f"{slug}.admob")
    if set(admob) != ADMOB_KEYS:
        fail(f"{slug}.admob must contain exactly {sorted(ADMOB_KEYS)}")
    require_map(entry["meta"], f"{slug}.meta")
    require_map(entry["frequency"], f"{slug}.frequency")
    require_map(entry["fallback"], f"{slug}.fallback")
    if entry["ads_enabled"] is False and entry["test_mode"] is not False:
        fail(f"{slug} cannot set test_mode when ads are disabled")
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


def validate_tmdb(config: dict) -> dict:
    tmdb = require_map(config.get("tmdb"), "tmdb")
    required = {"api_key", "api_base_url", "direct_mode_enabled"}
    if set(tmdb) != required:
        fail(f"tmdb must contain exactly {sorted(required)}")
    if tmdb["api_base_url"] != TMDB_BASE_URL:
        fail(f"tmdb.api_base_url must be {TMDB_BASE_URL}")
    if tmdb["direct_mode_enabled"] is not True:
        fail("tmdb.direct_mode_enabled must be true")
    if not isinstance(tmdb["api_key"], str) or not tmdb["api_key"].strip():
        fail("tmdb.api_key is missing; add the authorized public TMDB key before release")
    return tmdb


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
    tmdb = validate_tmdb(config)
    if set(config.get("apps", {})) != set(EXPECTED):
        fail("apps must contain exactly the supported stable slugs")
    defaults = require_map(config.get("defaults"), "defaults")
    if defaults.get("features") != {"movies_enabled": True, "series_enabled": True}:
        fail("safe defaults must keep movies and series enabled")
    if defaults.get("test_mode") is not False:
        fail("public defaults must keep test_mode disabled")
    all_ids = {}
    for slug, package in EXPECTED.items():
        entry = require_map(config["apps"].get(slug), f"apps.{slug}")
        if entry.get("package") != package:
            fail(f"{slug}.package must be {package}")
        for label, value in validate_ads(slug, entry):
            # Same ID may be reused across placements within one app; flag cross-app reuse.
            # Google canonical test IDs are intentionally shared.
            is_google_test = value.startswith("ca-app-pub-3940256099942544/")
            prev = all_ids.get(value)
            if prev and not prev.startswith(f"{slug}.") and not is_google_test:
                fail(f"duplicate non-empty ad ID {value!r}: {label} and {prev}")
            all_ids.setdefault(value, label)
    print(
        f"OK: validated config v{config['config_version']} for {len(EXPECTED)} apps; "
        f"direct TMDB={tmdb['direct_mode_enabled']}; api_key_present={bool(tmdb['api_key'].strip())}; "
        f"unique non-empty IDs={len(all_ids)}"
    )


if __name__ == "__main__":
    main()
