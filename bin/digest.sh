#!/usr/bin/env sh
set -eu
while IFS= read -r line; do
  case "$line" in
    \#*|"") continue ;;
    *ERROR*|*MISS*) printf "hit\t%s\n" "$line" ;;
  esac
done