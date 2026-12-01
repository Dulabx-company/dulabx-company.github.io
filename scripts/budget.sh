#!/usr/bin/env bash
set -euo pipefail

budget=150000
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
common_css="$repo_root/assets/style.css"
common_js="$repo_root/assets/fx.js"
common_bytes=$(( $(wc -c < "$common_css") + $(wc -c < "$common_js") ))

status=0

while IFS= read -r page; do
  page_bytes=$(wc -c < "$page")
  total=$(( page_bytes + common_bytes ))
  rel="${page#"$repo_root"/}"
  echo "$rel: $total bytes (budget $budget)"
  if [ "$total" -gt "$budget" ]; then
    echo "ERROR: $rel total $total bytes exceeds budget $budget bytes" >&2
    status=1
  fi
done < <(find "$repo_root" -name "*.html" -not -path "$repo_root/.git/*" -not -path "*/.git/*" -print | sort)

exit "$status"