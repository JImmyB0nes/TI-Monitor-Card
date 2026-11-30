#!/usr/bin/env bash
# Veroeffentlicht die Dashboard-Karte.
#
#   ./scripts/publish.sh 1.5.0 [quelle]
#
#   1.5.0   ohne v, die Marke heisst card-1.5.0
#   quelle  optionaler Commit oder Branch, voreingestellt HEAD
#
# Der Quelltext der Karte liegt im Repo TI-Monitor unter
# homeassistant/ti-monitor-card/. Diese Skript holt die fertige Datei dort,
# legt die Marke an und traegt sie in GitHub ein.
#
# GitHub ist die Quelle. Auf Forgejo keine Marken anlegen, der Repo dort ist
# ein Pull-Spiegel.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Benutzung: $0 <version> [quelle]" >&2
  exit 1
fi

VERSION="$1"
SOURCE="${2:-HEAD}"
TAG="card-${VERSION}"

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Die Version muss wie 1.5.0 aussehen, ohne v. Jetzt: $VERSION" >&2
  exit 1
fi

cd "$(dirname "$0")/.."

# Die fertige Datei, wahlweise aus dem Nachbar-Repo
if [[ -n "${CARD_SOURCE:-}" ]]; then
  cp "$CARD_SOURCE" dist/ti-monitor-card.js
  echo "Karte uebernommen aus $CARD_SOURCE"
fi

if [[ ! -f dist/ti-monitor-card.js ]]; then
  echo "dist/ti-monitor-card.js fehlt. Vorher die Karte uebernehmen." >&2
  exit 1
fi

if git rev-parse "$TAG" >/dev/null 2>&1; then
  echo "Die Marke $TAG gibt es schon." >&2
  exit 1
fi

# Nur der Inhalt des Ordners faehrt die Karte, die App bleibt aussen vor
if [[ -d ../TI-Monitor/homeassistant/ti-monitor-card ]]; then
  cp ../TI-Monitor/homeassistant/ti-monitor-card/ti-monitor-card.js dist/ti-monitor-card.js
  echo "Karte aus ../TI-Monitor uebernommen."
fi

node --test "tests/**/*.test.mjs"

git add dist/ti-monitor-card.js
git commit -m "Karte ${TAG}" --allow-empty

git tag -a "$TAG" -m "TI-Monitor Card ${VERSION}" "$SOURCE"
git push origin "main"
git push origin "$TAG"

gh release create "$TAG" dist/ti-monitor-card.js \
  --title "TI-Monitor Card ${VERSION}" \
  --notes "Dashboard-Karte ${VERSION}. Installation: https://my.home-assistant.io/redirect/hacs_repository/?owner=JImmyB0nes&repository=TI-Monitor-Card&category=plugin" \
  --repo JImmyB0nes/TI-Monitor-Card

echo "Fertig: $TAG"
echo "Download: https://github.com/JImmyB0nes/TI-Monitor-Card/releases/tag/${TAG}"
