#!/usr/bin/env bash
# Checks that a version is the one in the plugin header, the stable tag and the changelog.
# Usage: tools/check-version.sh <version>

set -eu

version="${1//./\\.}"

require() {
	grep -qxE "$2" "$1" || { echo "$1 has no line that matches: $2" >&2; exit 1; }
}

require asset-auto-cache-busting.php "Version: +$version"
require readme.txt "Stable tag: $version"
require readme.txt "= $version ="
