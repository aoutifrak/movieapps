#!/usr/bin/env python3
"""Idempotently replace the shared config URL in all requested apps."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OLD = "https://raw.githubusercontent.com/OWNER/REPOSITORY/main/movie-app-config/config.json"
APPS = (
    "hianime-app",
    "9anime-app",
    "kisskh-app",
    "aniwatch-app",
    "flixbaba-app",
    "mangabuddy-app",
    "mangago-app",
    "goojara-app",
    "hdhub4u-app",
    "animekai-app",
    "aniverse-app",
)


def main() -> None:
    if len(sys.argv) != 2 or not sys.argv[1].startswith("https://"):
        raise SystemExit("usage: python3 movie-app-config/replace_endpoint.py https://raw.githubusercontent.com/OWNER/REPOSITORY/main/movie-app-config/config.json")
    new = sys.argv[1].strip()
    changed = 0
    for app in APPS:
        paths = [
            ROOT / app / name
            for name in (".env.example", ".env.development", ".env.production")
        ]
        paths.append(ROOT / app / "lib/core/config/env.dart")
        for path in paths:
            text = path.read_text(encoding="utf-8")
            updated = text.replace(OLD, new)
            if updated != text:
                path.write_text(updated, encoding="utf-8")
                changed += 1
    print(f"updated {changed} files; rerunning this command is idempotent")


if __name__ == "__main__":
    main()
