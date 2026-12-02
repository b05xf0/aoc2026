#!/usr/bin/env bash
# usage: ./run.sh hs|js|cs 01 [example]
set -euo pipefail
cd "$(dirname "$0")"
lang=$1; day=$2
file="inputs/$day${3:+.$3}.txt"
[[ -f $file ]] || { echo "Input file not found: $file" >&2; exit 1; }
case $lang in
  hs) runghc "hs/Day$day.hs" < "$file" ;;
  js) node "js/day$day.js" < "$file" ;;
  cs) dotnet run "cs/Day$day.cs" < "$file" ;;
  *) echo "Unknown language: $lang (hs|js|cs)" >&2; exit 1 ;;
esac
