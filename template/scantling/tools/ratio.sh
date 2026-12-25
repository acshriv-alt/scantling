#!/bin/sh
# Process commits against product commits. If process has outrun product,
# Scantling has become the project: cut ceremony and record the cut.
# Usage: sh scantling/tools/ratio.sh ["30 days ago"]
#
# Product = SCANTLING_PRODUCT_PATTERN (code plus anything else users get,
# such as content/), or SCANTLING_CODE_PATTERN when that is unset. Merge
# commits are not counted: they carry no work of their own, and counting them
# as process overstated the ratio on every repo that merges branches.
ROOT=$(git rev-parse --show-toplevel)
. "$ROOT/scantling/config.sh"
SINCE=${1:-30 days ago}
PRODUCT=${SCANTLING_PRODUCT_PATTERN:-$SCANTLING_CODE_PATTERN}

# count <since>: prints "<product> <process>"
count() {
  c=0; p=0
  for sha in $(git log --no-merges --since="$1" --format=%H); do
    if git show --name-only --pretty=format: "$sha" | grep -qE "$PRODUCT"; then
      c=$((c + 1))
    else
      p=$((p + 1))
    fi
  done
  echo "$c $p"
}

set -- $(count "$SINCE")
CODE=$1; PROCESS=$2
TOTAL=$((CODE + PROCESS))
if [ "$TOTAL" -eq 0 ]; then
  echo "scantling: no commits since $SINCE"
  exit 0
fi

echo "scantling: since $SINCE, $CODE of $TOTAL commits carry product, $PROCESS carry only process."
if [ "$CODE" -eq 0 ]; then
  echo "scantling: ratio is $PROCESS:0. Nothing shipped in this window."
else
  R=$((PROCESS * 10 / CODE))
  echo "scantling: process:product is $((R / 10)).$((R % 10)):1 (target: at or below 1.0:1)."
fi

# A month-long window hides a bad week, and a printed number nobody acts on
# is decoration. When the last 7 days are above 1:1, say where the process
# went and what the usual cuts are, so the next session can make one.
set -- $(count "7 days ago")
WC=$1; WP=$2
if [ "$WP" -gt "$WC" ] && [ "$WP" -ge 5 ]; then
  echo "scantling: last 7 days: $WP process commits against $WC product. Cut something this week."
  echo "scantling: where the process commits went:"
  for sha in $(git log --no-merges --since="7 days ago" --format=%H); do
    f=$(git show --name-only --pretty=format: "$sha")
    printf '%s\n' "$f" | grep -qE "$PRODUCT" || printf '%s\n' "$f"
  done | grep . | sed -E 's#^(scantling/[^/]+(/[^/]+)?).*#\1#' | sort | uniq -c | sort -rn | head -5 | sed 's/^ */scantling:   /'
  echo "scantling: usual cuts: raise SCANTLING_AUDIT_MIN_TIER; SCANTLING_STATE_ON_PUSH=0;"
  echo "scantling: give slow checks a _PATHS pattern; fold small amendments into gate files, not new D- records;"
  echo "scantling: add non-code product dirs (content/) to SCANTLING_PRODUCT_PATTERN. Record the cut as a D-."
fi
exit 0
