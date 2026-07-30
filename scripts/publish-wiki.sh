#!/usr/bin/env bash
# Publish wiki/*.md to GitHub Wiki.
# First-time: open https://github.com/bluehive/my-pict-rhombus/wiki
# and click "Create the first page" (any stub), then re-run this script.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REMOTE="${WIKI_REMOTE:-https://github.com/bluehive/my-pict-rhombus.wiki.git}"
WORKDIR="${WIKI_WORKDIR:-$(mktemp -d)}"
cleanup() { [[ -z "${WIKI_WORKDIR:-}" ]] && rm -rf "$WORKDIR"; }
trap cleanup EXIT

if ! git ls-remote "$REMOTE" &>/dev/null; then
  cat <<EOF >&2
Wiki git remote not found yet: $REMOTE

1. Open https://github.com/bluehive/my-pict-rhombus/wiki
2. Create the first page (e.g. title Home, save)
3. Re-run: bash scripts/publish-wiki.sh
EOF
  exit 1
fi

git clone --depth 1 "$REMOTE" "$WORKDIR"
find "$WORKDIR" -maxdepth 1 -type f -name '*.md' -delete
cp -a "$ROOT/wiki"/. "$WORKDIR"/
cd "$WORKDIR"
git add -A
if git diff --cached --quiet; then
  echo "Wiki already up to date."
  exit 0
fi
git -c user.email="${GIT_AUTHOR_EMAIL:-wiki-bot@users.noreply.github.com}" \
    -c user.name="${GIT_AUTHOR_NAME:-my-pict-wiki}" \
    commit -m "docs: sync Japanese rhombus-pict wiki from repository"
git push origin HEAD
echo "Published wiki from $ROOT/wiki"
