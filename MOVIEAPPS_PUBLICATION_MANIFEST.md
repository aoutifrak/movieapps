# Movieapps publication manifest

Publication target: `https://github.com/aoutifrak/movieapps.git`
Workspace: `/home/aoutifra/Desktop/app-templates`

This manifest records the safe publication boundary. It was created for review; it does not initialize Git, commit, or push.

## Include exactly

- Root publication metadata: `.gitignore` and this manifest.
- `movie-app-config/`: `config.json`, `schema.json`, `README.md`, `validate_config.py`, and `replace_endpoint.py`.
- The complete non-generated, non-secret contents of these 11 app roots:
  - `hianime-app/`
  - `9anime-app/`
  - `kisskh-app/`
  - `aniwatch-app/`
  - `flixbaba-app/`
  - `mangabuddy-app/`
  - `mangago-app/`
  - `goojara-app/`
  - `hdhub4u-app/`
  - `animekai-app/`
  - `aniverse-app/`
- Within each app, include source, tests, assets, platform project files, web files, `store_assets/`, README/configuration files, and dependency lockfiles unless a pattern below excludes them.
- Include each app's `.env.example`; it contains placeholders only. Do not include `.env.development` or `.env.production`.
- No other shared workspace directory or script was identified as necessary. In particular, `ad-config-api/` is a MiniReels service, not a movie-app dependency.

## Exclude exactly

- Unrelated roots: `ad-config-api/`, `minireels-app/`, `translator-cloudflare-worker/`, `youcinetv/`, `_aab_backup/`, `test-evidence/`, and `__pycache__/`.
- Unrelated root artifacts: `new.Positions-*.csv`, `play_console_*.md`, and `upload_aabs_direct_api.*`.
- Dependencies, generated output, caches, and IDE/OS files anywhere: `node_modules/`, `build/`, `.dart_tool/`, `.pub-cache/`, `.gradle/`, `coverage/`, `.idea/`, `.vscode/`, `*.iml`, `.flutter-plugins`, `.flutter-plugins-dependencies`, `.DS_Store`, and `Thumbs.db`.
- Local secrets and credentials anywhere: `.env` and `.env.*` except `.env.example`, `key.properties`, `*.jks`, `*.keystore`, service-account/credential files, and any `*evidence*` path.
- Reused or unnecessary Firebase files anywhere: `google-services.json`, `GoogleService-Info.plist`, `firebase.json`, and `lib/firebase_options.dart`.
- Generated iOS files containing workspace-specific paths: `ios/Flutter/Generated.xcconfig` and `ios/Flutter/flutter_export_environment.sh`.
- Packaged release artifacts: `*.aab` and `*.apk`.

The root `.gitignore` is the executable form of this boundary. Existing per-app and Android `.gitignore` files were inspected and left unchanged.

## Secret scan findings (values redacted)

- All 11 apps have `.env.development` and `.env.production` files containing `APP_API_SECRET=[REDACTED]`; all 22 files are excluded.
- All 11 apps' `lib/core/config/env.dart` files contain a hardcoded fallback `APP_API_SECRET=[REDACTED]`. These are app-code findings, not ignored files. This is a publication blocker that requires code-owner remediation before a public commit; this task intentionally did not modify app code.
- All 11 apps contain reused `youcinetv` Firebase client configuration in `google-services.json`, `GoogleService-Info.plist`, and `lib/firebase_options.dart`, including a client API key `[REDACTED]`; these files are excluded as unnecessary and tied to the wrong/reused project.
- The 11 `firebase.json` files reference the reused `youcinetv-app` project and are excluded. Generated iOS Flutter files reference the local `youcinetv/mobile-app` path and are excluded.
- `.env.example` in each app contains only the placeholder `your-tmdb-api-key-here`; all 11 examples are included.
- `movie-app-config/config.json` has an empty TMDB key and empty ad IDs. No service-account private key, keystore, or `key.properties` file was found in the intended app roots.
- The workspace also contains credential-bearing evidence/env material under excluded unrelated roots; it is not part of this publication.

## Remote and local Git status at inspection

- `git ls-remote https://github.com/aoutifrak/movieapps.git` completed successfully with no refs returned: the remote was reachable and appeared empty at inspection time. The read-only probe did not validate write authorization.
- The workspace root was not a Git repository (`git status` reported `not a git repository`), so no local repository state was changed.

## Orchestrator commands after review

Do not run the following until the `lib/core/config/env.dart` fallback secret has been removed or otherwise approved by the code owner. These commands are intentionally not run in this attempt:

```bash
cd /home/aoutifra/Desktop/app-templates
git init
git branch -M main
git remote add origin https://github.com/aoutifrak/movieapps.git
git add .gitignore MOVIEAPPS_PUBLICATION_MANIFEST.md movie-app-config \
  hianime-app 9anime-app kisskh-app aniwatch-app flixbaba-app \
  mangabuddy-app mangago-app goojara-app hdhub4u-app animekai-app aniverse-app
git diff --cached --check
if git grep --cached -q -E "APP_API_SECRET=[^[:space:]]+|dotenv\\.env\\[['\"]APP_API_SECRET['\"]\\].*\\?\\?|private_key|client_email" -- ':!MOVIEAPPS_PUBLICATION_MANIFEST.md'; then
  echo 'Publication blocked: staged secret-like content found.' >&2
  exit 1
fi
git diff --cached --name-status
# Review the staged file list and diff here.
git commit -m "Publish movie app templates"
remote_refs="$(git ls-remote --heads origin)" || {
  echo 'Remote probe failed; stop before pushing.' >&2
  exit 1
}
if [ -n "$remote_refs" ]; then
  echo 'Remote is no longer empty; stop and reconcile histories before pushing.' >&2
  exit 1
fi
git push -u origin main
```

The final `git push` is guarded against a remote that becomes non-empty. Never use force-push for this publication.
