#!/bin/sh
# Build martyrology data from Divinum Officium Martyrologium files
set -e

SRCDIR="${1:-../divinum-officium-data/web/www/horas/English/Martyrologium}"
OUTDIR="data"

rm -rf "$OUTDIR"
mkdir -p "$OUTDIR"

# Copy all Martyrologium day files
for f in "$SRCDIR"/[0-9][0-9]-[0-9][0-9].txt; do
	key=$(basename "$f" .txt)
	cp "$f" "$OUTDIR/${key}.txt"
done

# Build index: key<tab>first line summary
: > index.tsv
for f in "$OUTDIR"/[0-9][0-9]-[0-9][0-9].txt; do
	key=$(basename "$f" .txt)
	# Get first non-empty, non-underscore line as summary
	title=$(grep -v '^_$' "$f" | grep -v '^$' | head -1 | cut -c1-80)
	printf '%s\t%s\n' "$key" "$title"
done | sort > index.tsv

echo "Built $(ls "$OUTDIR"/*.txt | wc -l | tr -d ' ') day files + index.tsv"
