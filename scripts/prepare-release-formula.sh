#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Verify an explicitly selected, already published alpha release, then stage
# and test its formula. Never creates a tag, release, commit on the tap or PR.
set -euo pipefail

version=${1:?usage: prepare-release-formula.sh VERSION SOURCE_REVISION OUTPUT_DIR}
revision=${2:?expected full approved commit SHA}
output=${3:?new output directory}
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+-alpha\.[0-9]+$ ]]
[[ "$revision" =~ ^[a-f0-9]{40}$ ]]
[[ ! -e "$output" ]]
mkdir -p "$output"
output=$(cd "$output" && pwd -P)
repo=geomichelon/AISEEU
tag="v$version"
archive="aiseeu-$version-aarch64-apple-darwin.tar.gz"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Only take an already-published pre-release, never a CI download URL.
gh release view "$tag" --repo "$repo" --json tagName,isDraft,isPrerelease > "$work/release.json"
python3 - "$work/release.json" "$tag" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
if data["tagName"] != sys.argv[2] or data["isDraft"] or not data["isPrerelease"]:
    raise SystemExit("Expected a published alpha pre-release")
PY

git clone --quiet --no-tags "https://github.com/$repo.git" "$work/source"
git -C "$work/source" fetch --quiet origin "refs/tags/$tag:refs/tags/$tag"
test "$(git -C "$work/source" rev-parse "$tag^{commit}")" = "$revision"
git -C "$work/source" merge-base --is-ancestor "$revision" origin/main
git -C "$work/source" checkout --quiet --detach "$revision"

mkdir "$work/dist"
gh release download "$tag" --repo "$repo" --dir "$work/dist" \
  --pattern "$archive" --pattern "$archive.sha256"
cd "$work/dist"
shasum -a 256 -c "$archive.sha256"
gh attestation verify "$archive" --repo "$repo" \
  --signer-workflow "$repo/.github/workflows/distribution.yml"
# The source renderer verifies archive membership, hashes, SBOM notice metadata
# and version. Additionally bind the archive to the selected exact source SHA.
python3 "$work/source/scripts/render_homebrew.py" \
  --archive "$work/dist/$archive" --output "$output/aiseeu.rb"
python3 - "$archive" "$revision" <<'PY'
import json, sys, tarfile
path = sys.argv[1]
with tarfile.open(path, "r:gz") as f:
    metadata = json.load(f.extractfile(path.removesuffix(".tar.gz") + "/BUILD-INFO.json"))
if metadata["source_revision"] != sys.argv[2]:
    raise SystemExit("Build revision does not match approved tag")
PY

# Temporary local Git tap, but the formula fetches the actual release URL
# and verifies the released archive's sha256. Fail if the CI runner has a
# conflicting formula/tap rather than replacing it.
tap="$work/tap"
mkdir -p "$tap/Formula"
cp "$output/aiseeu.rb" "$tap/Formula/aiseeu.rb"
git -C "$tap" init -q -b main
git -C "$tap" add Formula
git -C "$tap" -c user.name=CI -c user.email=ci@example.invalid -c commit.gpgsign=false commit -qm "Release candidate formula"
brew tap geomichelon/aiseeu-release-check "$tap"
brew install --formula geomichelon/aiseeu-release-check/aiseeu
brew test geomichelon/aiseeu-release-check/aiseeu
test "$("$(brew --prefix geomichelon/aiseeu-release-check/aiseeu)/bin/aiseeu" --version)" = "aiseeu $version"
printf '%s\n' "$revision" > "$output/source-revision.txt"
cp "$archive.sha256" "$output/archive.sha256"
printf 'Verified formula staged in %s (not published)\n' "$output"
