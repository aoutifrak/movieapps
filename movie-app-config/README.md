# Shared runtime configuration

This directory is the public runtime contract for the 11 movie and series apps. The configuration document is fetched only from the project raw GitHub URL:

`https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json`

Run the dependency-free checks from the repository root:

```bash
python3 movie-app-config/validate_config.py
python3 movie-app-config/validate_catalog.py
python3 -m unittest movie-app-config/test_contract.py
```

`config.json` contains the strict stable slug/package mapping, the required `tmdb` object, authoritative feature and watch settings, and complete independent ads blocks for every app. `tmdb.api_base_url` is fixed to `https://api.themoviedb.org/3`; apps attach `api_key`, `language`, and endpoint page parameters to direct TMDB requests. The public `api_key` value is intentionally not printed by validators or tests. A blank key is a release blocker and causes app requests to fail closed.

`features.movies_enabled` and `features.series_enabled` are authoritative. Repositories check the selected flag before any TMDB request. The `watch` object is also authoritative: watch actions are hidden when the selected flag is disabled or `base_url` is empty, and watch URLs are built only from that configured base using the existing builder semantics. No watch provider is inferred from TMDB.

Every app carries its own complete ads block. Ads are currently disabled, non-test, and empty in all 11 blocks; settings are never merged from another app.

The `catalog/` JSON files remain only as local validation/test fixtures and historical documentation. They are not executable runtime endpoints; direct TMDB is authoritative for metadata and content discovery.
