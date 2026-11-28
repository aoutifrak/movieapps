# Versioned static catalog

The apps read this project-owned catalog from raw GitHub only. `config.json` publishes the current catalog URLs and version. Catalog files are static JSON; the apps cache successful documents locally and perform filtering, pagination, details, credits, videos, and recommendations in memory.

## Contract v1

- `movies.v1.json` and `series.v1.json` contain `schema_version`, `catalog_version`, `media_type`, `page_size`, and `items`.
- Each item has an integer `id`, a display title (`title` or `name`), nullable project-hosted image paths, dates, ratings, overview, `genre_ids`, `categories`, `search_text`, `credits.cast`, `videos`, and `recommendation_ids`.
- Detail fields are embedded in each item, so details, credits, videos, and recommendations remain local after a catalog document is loaded.
- `genres.v1.json` contains `genres.movie` and `genres.tv` arrays of `{id,name}` objects.
- Images must be null, empty, or raw GitHub URLs under this repository. No third-party image host is part of the contract.
- Seed records are project-owned fictional/public-domain-safe fixtures and intentionally contain no scraped commercial catalog metadata.

The seed catalog contains 6 movies, 6 series, 4 movie genres, and 4 series genres.
