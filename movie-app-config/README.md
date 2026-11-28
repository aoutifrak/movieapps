# Shared movie app runtime configuration

This folder is a GitHub-ready, public runtime configuration document for the 11 Flutter apps in the parent workspace. It is intentionally not published by this workspace and contains no GitHub credentials or real TMDB secret.

## Endpoint

Every app uses this placeholder until publication:

`https://raw.githubusercontent.com/OWNER/REPOSITORY/main/movie-app-config/config.json`

Replace `OWNER/REPOSITORY` once, after publishing this folder, in each app's `ADS_CONFIG_URL` value and in `lib/core/config/env.dart` fallback. The endpoint is not live until you publish it.

One-command replacement from this workspace after publication:

```bash
python3 movie-app-config/replace_endpoint.py https://raw.githubusercontent.com/YOUR_OWNER/YOUR_REPOSITORY/main/movie-app-config/config.json
```

The replacement script only targets the 11 requested app folders, never `youcinetv/`, and is idempotent. Run it twice if you want to verify that the second run reports zero changed files.

## Document shape

`config.json` has a versioned schema, shared `defaults`, and an `apps` object keyed by stable app slug. Each app entry includes its package name and may override the defaults. The parser accepts the existing ads object (`ads_enabled`, network, mediation, AdMob/Meta IDs, frequency, fallback), feature switches, and TMDB settings.

The current document keeps ads disabled and all ad IDs empty because no verified package-specific production IDs were available in the source tree. Do not invent, reuse, or copy production IDs across packages. Test IDs should only be used with an explicitly published test configuration and `test_mode: true`.

`features.movies_enabled` and `features.series_enabled` default to `true` so a temporary endpoint failure does not blank existing apps. An explicit remote `false` disables that content type. The apps keep their existing `API_BASE_URL` proxy as the default data path. `tmdb.api_key` is blank and `tmdb.use_direct_api` is false; a raw GitHub file is public, so a key placed there is not secret. Direct TMDB mode is parsed and exposed but is reserved unless deliberately enabled.

## Validation

Run the dependency-free validator from the workspace root:

```bash
python3 movie-app-config/validate_config.py
```

The app-side runtime config treats the document as public static JSON, sends cache revalidation headers and a version query, uses a short-lived cache on fetch failure, and fails closed for ads. It never logs the full document, ad IDs, or TMDB key.
