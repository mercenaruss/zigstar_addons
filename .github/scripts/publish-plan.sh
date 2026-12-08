#!/usr/bin/env bash
# Decide what a build may publish, so that stable and beta never overwrite
# each other. Prints "publish=" and "tags<<" lines for GITHUB_OUTPUT.
#
# Usage: publish-plan.sh <version> <event> <branch: main or beta>
set -euo pipefail

version="$1"
event="$2"
branch="$3"

if [[ "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+b[0-9]+$ ]]; then
    beta="true"
elif [[ "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    beta="false"
else
    echo "::error::Version '${version}' must look like 1.2.3, or 1.2.3b1 for a beta" >&2
    exit 1
fi

if [[ "${branch}" == "main" && "${beta}" == "true" ]]; then
    echo "::error::Beta version ${version} cannot go to main, use the beta branch" >&2
    exit 1
fi

publish="false"
tags="${version}"
if [[ "${event}" == "push" ]]; then
    if [[ "${branch}" == "main" ]]; then
        publish="true"
        tags="${version}"$'\n'"latest"
    elif [[ "${branch}" == "beta" && "${beta}" == "true" ]]; then
        publish="true"
    fi
    # A stable version on beta (a sync from main) is built but not published
fi

echo "publish=${publish}"
echo "tags<<END_OF_TAGS"
echo "${tags}"
echo "END_OF_TAGS"
