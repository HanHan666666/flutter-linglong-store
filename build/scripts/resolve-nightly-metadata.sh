#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
. "$ROOT_DIR/build/scripts/lib/nightly-release-tag.sh"

# 每次从正式版重新派生目标补丁号，绝不在上一份 Nightly 上累加。
stable_tag="$(nightly_stable_tag "$ROOT_DIR" HEAD)"
stable_version="${stable_tag#v}"
patch="${stable_version##*.}"
base_version="${stable_version%.*}.$((10#$patch + 1))"

short_sha="$(git -C "$ROOT_DIR" rev-parse --short HEAD)"
if [[ -z "$short_sha" ]]; then
  echo "Failed to resolve current git SHA" >&2
  exit 1
fi

nightly_date="$(TZ=Asia/Shanghai date +%Y%m%d)"
nightly_label="${base_version}-nightly.${nightly_date}+${short_sha}"
nightly_tag="$(nightly_release_tag_from_date "$nightly_date")"

# 当月还没有发布时，比较最近月版的源码。查询旧版不改变新构建的发布目标。
lookup_tag="$(git -C "$ROOT_DIR" tag --list 'nightly-??????' --sort=-refname |
  awk -v current="$nightly_tag" '/^nightly-[0-9]+$/ && $0 <= current && !found { print; found=1 }')"
printf "lookup_tag=%q\n" "${lookup_tag:-$nightly_tag}"
printf "base_version=%q\n" "$base_version"
printf "nightly_date=%q\n" "$nightly_date"
printf "short_sha=%q\n" "$short_sha"
printf "nightly_label=%q\n" "$nightly_label"
printf "nightly_tag=%q\n" "$nightly_tag"
