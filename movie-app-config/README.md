# Shared runtime configuration

This directory is the public, static runtime contract for the 11 movie apps. Runtime configuration, movie/series content, genres, metadata, and assets are fetched only from the project raw GitHub path:

`https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/`

Run the dependency-free checks from the repository root:

```bash
python3 movie-app-config/validate_config.py
python3 movie-app-config/validate_catalog.py
```

`config.json` schema v2 contains the strict stable slug/package mapping, catalog URLs, feature flags, ads-off defaults, and complete independent ads blocks for every app. The parser never merges ads settings from `defaults` into a selected app. Every app block must carry `ads_enabled`, `primary_network`, `meta_mediation_enabled`, `test_mode`, `admob`, `meta`, `frequency`, and `fallback`; missing blocks or duplicate non-empty IDs are validation errors.

`features.movies_enabled` and `features.series_enabled` are authoritative: the corresponding sections hide and their repositories return empty results without fetching catalog documents. The current 6 movie / 6 series seed records are project-owned demo data with embedded details, credits, videos, recommendations, categories, search text, and pagination metadata. Images are null/local-fallback or project raw GitHub resources only.

No external metadata configuration, API proxy, API secret, watch URL, or external poster host is part of this executable contract. Ads remain disabled with empty IDs in all 11 app blocks until independently verified, package-specific production IDs are supplied.
