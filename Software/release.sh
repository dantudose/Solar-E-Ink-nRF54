#!/bin/zsh
# Publish a clock firmware release on the update page (https://dantudose.github.io/solar-e-ink/update/).
#
#   1. raise the version in clock/VERSION and write its notes in clock/CHANGELOG.md (## <version>, en: / ro:)
#   2. ./release.sh
#   3. look at the page, then commit and push both repositories (the script prints the commands)
#
# It builds the clock from scratch, signed with the project's key (~/.solar-eink-keys/signing-key.pem, never
# in the repository), checks the image with the update page's own code (smp.js, in Node) against the public
# key (common/signing_key_public.pem), and puts it with firmware.json into the site's working copy. The
# release it replaces stays there as the previous version, which the page offers to go back to.
# Nothing is committed or pushed. SITE=<folder> picks another working copy of the site.
set -e
HERE="${0:A:h}"
REPO="${HERE:h}"
SITE="${SITE:-$HOME/Documents/Site/dantudose.github.io}"
PAGE="$SITE/public/solar-e-ink/update"
KEY="$HOME/.solar-eink-keys/signing-key.pem"
PUB="$HERE/common/signing_key_public.pem"

[[ -f "$KEY" ]] || { echo "no signing key $KEY: releases are signed with the project's key"; exit 1; }
[[ -f "$PAGE/smp.js" ]] || { echo "no update page in $PAGE (SITE=...)"; exit 1; }
grep -q "$(grep -v -- ----- "$PUB" | tr -d '\n')" "$PAGE/index.html" ||
  { echo "the update page does not check against the key in $PUB"; exit 1; }

VER=$(awk -F' *= *' '/^VERSION_MAJOR/{a=$2} /^VERSION_MINOR/{b=$2} /^PATCHLEVEL/{c=$2} END{print a "." b "." c}' "$HERE/clock/VERSION")
notes() {     # the line "<language>: ..." under "## <version>" in the changelog
  awk -v head="## $VER" -v key="$1: " '$0 == head {f = 1; next} /^## / {f = 0}
      f && index($0, key) == 1 {print substr($0, length(key) + 1); exit}' "$HERE/clock/CHANGELOG.md"
}
EN=$(notes en); RO=$(notes ro)
[[ -n "$EN" && -n "$RO" ]] || { echo "clock/CHANGELOG.md has no 'en:' and 'ro:' lines under '## $VER'"; exit 1; }
OLD=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$PAGE/firmware.json" 2>/dev/null)
if [[ -n "$OLD" && ( "$OLD" == "$VER" || "$(printf '%s\n%s\n' "$OLD" "$VER" | sort -t. -k1,1n -k2,2n -k3,3n | tail -1)" != "$VER" ) ]]; then
  echo "version $VER is not newer than the published $OLD: raise it in clock/VERSION"; exit 1
fi
[[ -z "$(git -C "$REPO" status --porcelain -- Software/clock Software/common ':!*.bin' ':!*.hex')" ]] ||
  echo "note: this release includes uncommitted changes in Software/clock or Software/common; commit them with it"

BUILD=$(mktemp -d)
trap 'rm -rf "$BUILD"' EXIT
BUILD_ROOT="$BUILD" SIGNING_KEY="$KEY" "$HERE/build.sh" clock
IMG="$HERE/clock/clock.signed.bin"
node --input-type=module - "$PAGE/smp.js" "$IMG" "$PUB" "$VER" <<'JS'
import fs from 'fs'; import { pathToFileURL } from 'url';
const [mod, img, pem, ver] = process.argv.slice(-4);
const { imageInfo, verifyImage } = await import(pathToFileURL(mod).href);
const bytes = new Uint8Array(fs.readFileSync(img));
const key = Buffer.from(fs.readFileSync(pem, 'utf8').replace(/-----[^-]+-----|\s/g, ''), 'base64');
const check = await verifyImage(bytes, key), info = imageInfo(bytes);
if (check.ok !== true || !info || info.version !== ver) {
  console.error('the image does not pass the page\'s check:', check, info); process.exit(1);
}
console.log(`checked with the page's code: version ${info.version}, signature valid`);
JS

FILE="clock-$VER.signed.bin"
# The release being replaced stays on the page as the previous version (the page offers to go back to it);
# anything older goes.
PREV=$(node -e '
  const fs = require("fs"), dir = process.argv[1];
  try {
    const m = JSON.parse(fs.readFileSync(dir + "/firmware.json", "utf8"));
    if (m.version && m.file && fs.existsSync(dir + "/" + m.file)) console.log(m.version + " " + m.file + " " + m.date);
  } catch (e) {}' "$PAGE")
PREV_VER=${PREV%% *}; PREV_FILE=${${PREV#* }%% *}; PREV_DATE=${PREV##* }
for f in "$PAGE"/clock*.signed.bin(N); do
  [[ -n "$PREV" && ${f:t} == "$PREV_FILE" ]] || rm -f "$f"
done
cp "$IMG" "$PAGE/$FILE"
json() { local s=${1//\\/\\\\}; print -r -- "${s//\"/\\\"}"; }
PREVIOUS=""
[[ -z "$PREV" ]] || PREVIOUS=$',\n  "previous": { "version": "'$PREV_VER'", "file": "'$PREV_FILE'", "date": "'$PREV_DATE'" }'
cat > "$PAGE/firmware.json" <<JSON
{
  "version": "$VER",
  "file": "$FILE",
  "date": "$(date +%Y-%m-%d)",
  "notes": {
    "en": "$(json "$EN")",
    "ro": "$(json "$RO")"
  }$PREVIOUS
}
JSON
cat <<DONE

Release $VER is in $PAGE ($FILE, firmware.json)${PREV:+; the previous version stays: $PREV_FILE}.
Look at it (cd "$SITE" && npm run dev), then publish:
  git -C "$REPO" add Software && git -C "$REPO" commit -m "Clock firmware $VER" && git -C "$REPO" tag -a v$VER -m "Clock firmware $VER" && git -C "$REPO" push --follow-tags
  git -C "$SITE" add public/solar-e-ink/update && git -C "$SITE" commit -m "Solar E-Ink clock firmware $VER" && git -C "$SITE" push
DONE
