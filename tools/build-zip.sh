#!/usr/bin/env bash
# Builds the zip that WordPress installs, with only the files a site needs.
# Usage: tools/build-zip.sh <tag or commit> <output.zip>

set -eu

git archive --format=zip --prefix=asset-auto-cache-busting/ --output="$2" "$1" asset-auto-cache-busting.php index.php readme.txt README.md LICENSE
