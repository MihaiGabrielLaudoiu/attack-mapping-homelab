#!/bin/bash
# Checks that every technique ID and name in docs/mapping.md exists in the official
# MITRE ATT&CK Enterprise STIX release and is neither revoked nor deprecated.
# Read-only: downloads one JSON file into a temporary directory.
#
# Usage: ./verify_ids.sh [version]     (default: 20.1)

VERSION="${1:-20.1}"
URL="https://raw.githubusercontent.com/mitre-attack/attack-stix-data/master/enterprise-attack/enterprise-attack-${VERSION}.json"
HERE="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "$URL" -o "$TMP/attack.json" || { echo "download failed: $URL"; exit 2; }

jq -r '.objects[]
  | select(.type=="attack-pattern" and (.revoked|not) and (.x_mitre_deprecated|not))
  | [(.external_references[]|select(.source_name=="mitre-attack")|.external_id), .name]
  | @tsv' "$TMP/attack.json" > "$TMP/valid.tsv"

bad=0
total=0
while IFS=$'\t' read -r id name; do
  ((total++))
  if ! grep -qxF "$id"$'\t'"$name" "$TMP/valid.tsv"; then
    echo "MISMATCH: $id $name"
    ((bad++))
  fi
done < <(grep -hoE '^\| \[T[0-9]{4}(\.[0-9]{3})?\]\([^)]*\) \| [^|]+\|' "$HERE"/docs/mapping.md |
  sed -E 's/^\| \[(T[0-9.]+)\]\([^)]*\) \| (.*[^ ]) *\|$/\1\t\2/')

echo "checked $total techniques against ATT&CK Enterprise v${VERSION}: $bad mismatch(es)"
(( bad == 0 ))
