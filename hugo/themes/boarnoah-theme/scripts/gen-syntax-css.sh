#!/usr/bin/env bash
# Regenerates assets/css/syntax.css (Chroma token colours, light + dark).
# Backgrounds are dropped: code.css owns them via the --surface token.
# Usage (from the theme dir): scripts/gen-syntax-css.sh [light-style] [dark-style]
set -euo pipefail
light=${1:-github}
dark=${2:-github-dark}
strip() { grep -vE '^(/\* Generated|$)|/\* (Background|PreWrapper) \*/'; }
{
  echo '/* Syntax highlighting. GENERATED: see scripts/gen-syntax-css.sh. Do not edit by hand. */'
  hugo gen chromastyles --style="$light" | strip
  echo
  echo '@media (prefers-color-scheme: dark) {'
  hugo gen chromastyles --style="$dark" | strip | sed 's/^/  /'
  echo '}'
} > "$(dirname "$0")/../assets/css/syntax.css"
