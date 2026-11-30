# Privacy Policy

This app provides movie and series browsing using TMDB metadata and public project runtime settings. It does not require account registration for core browsing features.

## TMDB and runtime configuration

Movie and series titles, artwork paths, genres, credits, videos, recommendations, and person search results are fetched directly from TMDB at `https://api.themoviedb.org/3`. The app fetches feature flags, watch settings, and independent ads settings only from the project raw GitHub configuration document:

`https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json`

The app does not use a proxy or arbitrary metadata backend. Watch actions remain hidden when disabled by GitHub configuration or when its configured base URL is empty. TMDB credentials are not loaded from `.env`; the authorized public key is read from the public runtime configuration.

## Advertising

Advertising is currently disabled. The runtime configuration contains no production ad identifiers, and the app does not currently serve banner, interstitial, native, or rewarded ads.

## Notifications and optional Firebase services

When Firebase services are configured for a build, the app may use Firebase Crashlytics for crash reports, Firebase Analytics for aggregated usage measurement, and Firebase Cloud Messaging for push notifications. The app does not send FCM tokens to a separate content or advertising backend.

## Local data

Favorites and recently viewed items are stored on the device. The app may store normal runtime caches needed for offline resilience. No account registration is required for these features.

See the [TMDB privacy policy](https://www.themoviedb.org/privacy-policy) for TMDB's processing terms. This policy should be reviewed before final publication if enabled services or data practices change.
