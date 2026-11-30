# Legacy catalog fixtures

These small JSON documents are retained as local validator/test fixtures and architecture history only. They are not fetched by the apps at runtime.

Runtime movie and series metadata, genres, credits, videos, recommendations, and person search are fetched directly from TMDB using the public `tmdb` configuration in the parent `config.json`. Do not add these fixture URLs back to executable app configuration.
