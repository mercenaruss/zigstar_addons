#!/usr/bin/env bash
# Verify that built-in firmware downloads still work and match their hashes,
# and that firmware links in the documentation are reachable.
set -euo pipefail

workdir=$(mktemp -d)
trap 'rm -rf "${workdir}"' EXIT

failed=0
checked=0

fetch() {
    curl --silent --show-error --fail --location --proto '=https' \
        --retry 3 --max-time 120 -o "$2" "$1"
}

while read -r build type sha256 url; do
    [[ -z "${build}" || "${build}" == \#* ]] && continue
    option="${build} ${type}"
    checked=$((checked + 1))
    if ! fetch "${url}" "${workdir}/firmware.zip"; then
        echo "::error::${option}: download failed: ${url}"
        failed=1
    elif ! echo "${sha256}  ${workdir}/firmware.zip" | sha256sum --check --status; then
        echo "::error::${option}: checksum mismatch: ${url}"
        failed=1
    elif ! unzip -tq "${workdir}/firmware.zip" > /dev/null; then
        echo "::error::${option}: not a valid zip: ${url}"
        failed=1
    else
        echo "OK ${option}"
    fi
done < <(cat ./*/rootfs/etc/zigstar/firmware.list)

if [[ "${checked}" -eq 0 ]]; then
    echo "::error::No firmware entries found"
    failed=1
fi

while read -r url; do
    if fetch "${url}" "${workdir}/doc.zip"; then
        echo "OK documentation link ${url##*/}"
    else
        echo "::error::Dead firmware link in documentation: ${url}"
        failed=1
    fi
done < <(grep -rhoE "https://[^) \"]+\.(zip|gbl)" ./*/DOCS.md ./*/README.md | sort -u)

exit "${failed}"
