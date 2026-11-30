# Privacy policy

This app fetches movie and series metadata from TMDB at `https://api.themoviedb.org/3`, including titles, artwork paths, genres, credits, videos, recommendations, and person search results. The app also fetches its public runtime settings from the project raw GitHub configuration URL.

The app does not load TMDB credentials from `.env`, does not load a private API secret, and does not contact a proxy or arbitrary metadata backend. Watch actions are available only when the public GitHub config enables them and supplies a non-empty watch base URL.

See the [TMDB privacy policy](https://www.themoviedb.org/privacy-policy) for TMDB's processing terms.
