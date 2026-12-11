#!/usr/bin/env bash
set -euo pipefail

REPO="futureme43/versify-music-"
TAG="v1.0.0"
TITLE="Versify v1.0.0"
RELEASE_APK="/mnt/c/Users/johnl/Downloads/versify-v1.0.0.apk"
APK_NAME="versify-v1.0.0.apk"
HOMEPAGE="https://versify.versamovies.site"
DESCRIPTION="Ad-free Android music streaming app (APK) with background playback, native audio FX & EQ presets, Spotify CSV playlist import, offline SQLite cache, synced Jam rooms, and on-device Hey Versify wake-word control."
TOPICS_CSV="android,android-app,apk,music,music-player,music-streaming,free-music,ad-free,offline-music,synced-lyrics,spotify-playlist,equalizer,audio-effects,voice-assistant,wake-word,group-listening,dark-mode"
NOTES_FILE="/tmp/versify-${TAG//[^a-zA-Z0-9._-]/_}-$$.md"

echo "=== 1. Locating Source APK & Computing SHA-256 ==="
RAW_APK=""
for candidate in \
  "/mnt/c/Users/johnl/Downloads/versify" \
  "/mnt/c/Users/johnl/Downloads/versify.apk" \
  "/mnt/c/Users/johnl/Downloads/Versify" \
  "/mnt/c/Users/johnl/Downloads/Versify.apk"
do
  if [ -f "$candidate" ]; then
    RAW_APK="$candidate"
    break
  fi
done

if [ -z "$RAW_APK" ]; then
  echo "ERROR: Could not find 'versify' or 'versify.apk' in /mnt/c/Users/johnl/Downloads/"
  exit 1
fi

cp "$RAW_APK" "$RELEASE_APK"
APK_SIZE=$(ls -lh "$RELEASE_APK" | awk '{print $5}')
SHA256_HASH=$(sha256sum "$RELEASE_APK" | awk '{print $1}')
echo "Source: $RAW_APK"
echo "Asset:  $RELEASE_APK ($APK_SIZE)"
echo "SHA256: $SHA256_HASH"

echo "=== 2. Pushing Repository Changes ($REPO) ==="
rm -f ./*:Zone.Identifier ./assets/*:Zone.Identifier ./assets/screenshots/*:Zone.Identifier 2>/dev/null || true
BRANCH=$(git rev-parse --abbrev-ref HEAD)
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Publish Versify $TAG release portal and assets"
fi
git push -u origin "$BRANCH"

echo "=== 3. Checking GitHub CLI Auth ==="
gh auth status >/dev/null 2>&1 || {
  echo "ERROR: 'gh' is not authenticated. Run 'gh auth login' once and re-run this script."
  exit 1
}

echo "=== 4. Updating Repository Metadata & Topics ==="
gh repo edit "$REPO" --description "$DESCRIPTION" --homepage "$HOMEPAGE" >/dev/null || true

if [ -n "$TOPICS_CSV" ]; then
  CLEAN_TOPICS=$(echo "$TOPICS_CSV" | tr -d '[:space:]')
  gh repo edit "$REPO" --add-topic "$CLEAN_TOPICS" >/dev/null || \
    echo "Note: Topics skipped (repo may already be at GitHub's 20-topic limit)."
fi

echo "=== 5. Writing Release Notes ==="
cat << NOTES_EOF > "$NOTES_FILE"
## What's New in $TITLE

- **Ad-Free Audio Playback & Native Audio FX** — Background playback with media controls, multi-source audio resolution, \`HIGH\` / \`AUTO\` / \`LOW\` quality presets, custom EQ presets, and full-screen Now Playing with synced/plain lyrics and True Shuffle.
- **Playlists, Cloud Sync & Offline Mode** — Spotify CSV playlist importing, custom playlists and Liked Songs, cloud library sync, and local SQLite offline caching with True Offline Mode.
- **Jam Sessions & On-Device "Hey Versify"** — Synchronized group listening rooms with shareable codes and QR scanning, plus on-device wake-word detection and Android system assistant integration.

## Package Details

- **Package:** \`com.versa23.versify\`
- **Version:** \`1.0.0\` (Tag \`$TAG\`)
- **File:** \`$APK_NAME\` ($APK_SIZE)
- **Direct Download:** https://versify.versamovies.site/versify.apk

## Installation on Android

1. Download \`$APK_NAME\` from **Assets** below.
2. Open the downloaded \`.apk\` file from your browser downloads or file manager.
3. When prompted by Android, enable **Allow from this source** for your browser or file manager, then tap **Install**.

## SHA-256 Verification

\`\`\`text
$SHA256_HASH  $APK_NAME
\`\`\`
NOTES_EOF

echo "=== 6. Publishing GitHub Release $TAG & Uploading APK ==="
if gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
  gh release edit "$TAG" --repo "$REPO" --title "$TITLE" --notes-file "$NOTES_FILE"
  gh release upload "$TAG" "$RELEASE_APK" --repo "$REPO" --clobber
else
  gh release create "$TAG" "$RELEASE_APK" \
    --repo "$REPO" \
    --target "$BRANCH" \
    --title "$TITLE" \
    --notes-file "$NOTES_FILE"
fi

rm -f "$NOTES_FILE"

echo "=== 7. Release Published ==="
gh release view "$TAG" --repo "$REPO" --json url,tagName,assets --jq '{url: .url, tag: .tagName, assets: [.assets[].name]}'
