# Shared movie app runtime configuration

This folder contains the public runtime configuration document for the 11 Flutter apps in the parent workspace. It is published at the live, publicly readable endpoint below and contains no GitHub credentials or real TMDB secret.

## Endpoint

Every app uses this live public endpoint:

`https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json`

If the config moves to another repository, update each app's `ADS_CONFIG_URL` value and the `lib/core/config/env.dart` fallback to that repository's raw GitHub URL.

One-command replacement for the current publication, or for a future repository migration:

```bash
python3 movie-app-config/replace_endpoint.py https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json
```

For a migration, replace the command's URL argument with the new repository's raw URL.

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
