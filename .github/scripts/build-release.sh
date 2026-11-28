#!/usr/bin/env bash
set -euo pipefail

mkdir -p dist
git archive --format=zip --prefix=coursestartnotify/ --output=dist/local_coursestartnotify.zip HEAD
unzip -Z1 dist/local_coursestartnotify.zip > dist/release-files.txt
grep -Fxq 'coursestartnotify/version.php' dist/release-files.txt
test "$(cut -d/ -f1 dist/release-files.txt | sort -u)" = "coursestartnotify"
rm dist/release-files.txt
