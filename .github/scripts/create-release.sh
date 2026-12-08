#!/usr/bin/env bash
# Tag a published add-on version and create its GitHub release, once.
#
# Usage: create-release.sh <add-on directory> <commit>
# Needs GH_TOKEN. Set DRY_RUN=true to only print what would be done.
set -euo pipefail

addon="$1"
commit="$2"

version=$(sed -n 's/^version: *//p' "${addon}/config.yaml" | head -n1 | tr -d "\"' ")
name=$(sed -n 's/^name: *//p' "${addon}/config.yaml" | head -n1 | tr -d "\"'")
tag="${addon}-v${version}"

# The changelog section of this version, up to the next one
notes=$(awk -v heading="## ${version}" '
    $0 == heading { found = 1; next }
    found && /^## / { exit }
    found { print }
' "${addon}/CHANGELOG.md")
if [[ -z "${notes//[[:space:]]/}" ]]; then
    echo "::error::${addon}/CHANGELOG.md has no '## ${version}' section" >&2
    exit 1
fi

args=(--title "${name} ${version}" --notes "${notes}" --target "${commit}")
if [[ "${version}" == *b* ]]; then
    args+=(--prerelease)
fi

if [[ "${DRY_RUN:-false}" == "true" ]]; then
    echo "Would create ${tag}: ${args[*]}"
elif gh release view "${tag}" > /dev/null 2>&1; then
    echo "Release ${tag} already exists"
else
    gh release create "${tag}" "${args[@]}"
fi
