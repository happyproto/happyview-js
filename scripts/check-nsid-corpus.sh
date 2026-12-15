#!/usr/bin/env bash
#
# Compare packages/nsid's interop corpus with the happyview-nsid crate's copy.
#
#   check-nsid-corpus.sh [ref]
#
# ref is the HappyView branch or commit to compare against (default: beta).
set -euo pipefail

ref=${1:-beta}
here=$(cd "$(dirname "$0")/.." && pwd)
base="https://raw.githubusercontent.com/gamesgamesgamesgamesgames/happyview/$ref/crates/happyview-nsid/tests/interop"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

status=0
for file in nsid_syntax_valid.txt nsid_syntax_invalid.txt; do
  curl -fsSL --retry 3 -o "$tmp/$file" "$base/$file"
  if cmp -s "$here/packages/nsid/tests/interop/$file" "$tmp/$file"; then
    echo "$file matches happyview@$ref"
  else
    echo "::error::$file differs from crates/happyview-nsid/tests/interop/$file on happyview@$ref"
    diff "$here/packages/nsid/tests/interop/$file" "$tmp/$file" || true
    status=1
  fi
done
exit "$status"
