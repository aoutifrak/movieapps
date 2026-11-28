#!/usr/bin/env python3
"""Dependency-free validator for the versioned GitHub catalog contract."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CATALOG = ROOT / "catalog"
RAW_PREFIX = "https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/"


def fail(message: str) -> None:
    raise SystemExit(f"ERROR: {message}")


def obj(value, label: str) -> dict:
    if not isinstance(value, dict):
        fail(f"{label} must be an object")
    return value


def items(path: Path, media_type: str) -> list[dict]:
    try:
        document = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(f"{path}: {exc}")
    if document.get("schema_version") != 1 or document.get("catalog_version") != 1:
        fail(f"{path}: expected schema/catalog version 1")
    if document.get("media_type") != media_type:
        fail(f"{path}: media_type must be {media_type}")
    values = document.get("items")
    if not isinstance(values, list) or not values:
        fail(f"{path}: items must be a non-empty array")
    ids = set()
    for index, item in enumerate(values):
        item = obj(item, f"{path} item {index}")
        if not isinstance(item.get("id"), int) or item["id"] in ids:
            fail(f"{path} item {index}: ids must be unique integers")
        ids.add(item["id"])
        title_key = "title" if media_type == "movie" else "name"
        if not isinstance(item.get(title_key), str) or not item[title_key].strip():
            fail(f"{path} item {index}: missing {title_key}")
        for key in ("genre_ids", "categories", "credits", "videos", "recommendation_ids"):
            if key not in item:
                fail(f"{path} item {index}: missing {key}")
        if not isinstance(item["genre_ids"], list) or not all(isinstance(v, int) for v in item["genre_ids"]):
            fail(f"{path} item {index}: genre_ids must be integer array")
        if not isinstance(item["categories"], list) or not all(isinstance(v, str) for v in item["categories"]):
            fail(f"{path} item {index}: categories must be string array")
        credits = obj(item["credits"], f"{path} item {index} credits")
        if not isinstance(credits.get("cast"), list):
            fail(f"{path} item {index}: credits.cast must be array")
        if not isinstance(item["videos"], list):
            fail(f"{path} item {index}: videos must be array")
        for video in item["videos"]:
            video = obj(video, "video")
            if not all(isinstance(video.get(key), (str, type(None))) for key in ("key", "url")):
                fail(f"{path} item {index}: video key/url must be strings or null")
        if not isinstance(item["recommendation_ids"], list) or not all(isinstance(v, int) for v in item["recommendation_ids"]):
            fail(f"{path} item {index}: recommendation_ids must be integer array")
        for key in ("poster_path", "backdrop_path"):
            value = item.get(key)
            if value and (not value.startswith(RAW_PREFIX) or "movie-app-config/" not in value):
                fail(f"{path} item {index}: {key} must be null/empty or repository raw GitHub URL")
    return values


def main() -> None:
    movies = items(CATALOG / "movies.v1.json", "movie")
    series = items(CATALOG / "series.v1.json", "tv")
    try:
        genres = json.loads((CATALOG / "genres.v1.json").read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(str(exc))
    if genres.get("schema_version") != 1 or genres.get("catalog_version") != 1:
        fail("genres: expected schema/catalog version 1")
    for key in ("movie", "tv"):
        values = genres.get("genres", {}).get(key)
        if not isinstance(values, list) or not values or any(not isinstance(v.get("id"), int) or not isinstance(v.get("name"), str) for v in values):
            fail(f"genres.{key} must contain {id,name} objects")
    config = json.loads((ROOT / "config.json").read_text(encoding="utf-8"))
    catalog = config.get("catalog", {})
    for key in ("movies_url", "series_url", "genres_url"):
        if not re.fullmatch(r"https://raw\.githubusercontent\.com/aoutifrak/movieapps/main/movie-app-config/catalog/[^/]+\.json", catalog.get(key, "")):
            fail(f"config.catalog.{key} must use the project raw GitHub catalog")
    print(f"OK: catalog v1 validated ({len(movies)} movies, {len(series)} series, 4 genres per media type)")


if __name__ == "__main__":
    main()
