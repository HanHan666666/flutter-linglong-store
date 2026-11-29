#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
IMAGE_TAG="${LINGLONG_RELEASE_IMAGE_TAG:-linglong-store/debian10-release:local}"
DEFAULT_CACHE_ROOT="${TMPDIR:-/tmp}/linglong-store-release-cache"
if [[ -n "${GITEA_DOCKER_WORKSPACE:-}" ]]; then
  # Gitea 任务容器的 /tmp 对宿主 Docker 不可见，缓存放在同一工作区卷内。
  DEFAULT_CACHE_ROOT="$ROOT_DIR/build/tmp/release-cache"
fi
CACHE_ROOT="${LINGLONG_RELEASE_CACHE_ROOT:-$DEFAULT_CACHE_ROOT}"
WORKSPACE_CACHE_ROOT="$CACHE_ROOT/$(basename "$ROOT_DIR")"
HOME_DIR="$WORKSPACE_CACHE_ROOT/home"
PUB_CACHE_DIR="$WORKSPACE_CACHE_ROOT/pub-cache"
FLUTTER_CACHE_DIR="$WORKSPACE_CACHE_ROOT/flutter-cache"
GIT_COMMON_DIR="${GIT_COMMON_DIR:-}"
GIT_DIR_PATH="${GIT_DIR_PATH:-}"
DOCKER_PLATFORM="${DOCKER_PLATFORM:-}"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <script-path> [args...]" >&2
  exit 64
fi

SCRIPT_PATH="$1"
shift

# Gitea 的 Docker daemon 与任务容器看到的工作区路径不同，保留相对路径。
docker_mount_source() {
  local directory="$1"
  local workspace="${GITHUB_WORKSPACE:-}"
  workspace="${workspace%/}"

  if [[ -z "${GITEA_DOCKER_WORKSPACE:-}" ]]; then
    printf '%s\n' "$directory"
  elif [[ -n "$workspace" && ( "$directory" == "$workspace" || "$directory" == "$workspace/"* ) ]]; then
    printf '%s%s\n' "${GITEA_DOCKER_WORKSPACE%/}" "${directory#"$workspace"}"
  else
    printf 'Cannot mount %s: Gitea release paths must be inside GITHUB_WORKSPACE.\n' "$directory" >&2
    return 1
  fi
}

DOCKER_ROOT_DIR="$(docker_mount_source "$ROOT_DIR")"
DOCKER_CACHE_DIR="$(docker_mount_source "$WORKSPACE_CACHE_ROOT")"
mkdir -p "$HOME_DIR" "$PUB_CACHE_DIR" "$FLUTTER_CACHE_DIR"

resolve_git_path() {
  local git_path="$1"

  if [[ -z "$git_path" ]]; then
    return 0
  fi

  if [[ "$git_path" = /* ]]; then
    printf '%s\n' "$git_path"
    return 0
  fi

  printf '%s/%s\n' "$ROOT_DIR" "$git_path"
}

if [[ -z "$GIT_COMMON_DIR" ]] && git -C "$ROOT_DIR" rev-parse --git-common-dir > /dev/null 2>&1; then
  GIT_COMMON_DIR="$(resolve_git_path "$(git -C "$ROOT_DIR" rev-parse --git-common-dir)")"
fi

if [[ -z "$GIT_DIR_PATH" ]] && git -C "$ROOT_DIR" rev-parse --git-dir > /dev/null 2>&1; then
  GIT_DIR_PATH="$(resolve_git_path "$(git -C "$ROOT_DIR" rev-parse --git-dir)")"
fi

if [[ -n "$DOCKER_PLATFORM" ]]; then
  docker buildx build \
    --load \
    --platform "$DOCKER_PLATFORM" \
    -f "$ROOT_DIR/build/docker/debian10-release.Dockerfile" \
    -t "$IMAGE_TAG" \
    "$ROOT_DIR"
else
  docker build \
    -f "$ROOT_DIR/build/docker/debian10-release.Dockerfile" \
    -t "$IMAGE_TAG" \
    "$ROOT_DIR"
fi

docker_run_cmd=(
  docker run
  --rm
  --user "$(id -u):$(id -g)"
  -e HOME="$HOME_DIR"
  -e PUB_CACHE="$PUB_CACHE_DIR"
  -e GIT_CONFIG_COUNT=2
  -e GIT_CONFIG_KEY_0=safe.directory
  -e "GIT_CONFIG_VALUE_0=$ROOT_DIR"
  -e GIT_CONFIG_KEY_1=safe.directory
  -e GIT_CONFIG_VALUE_1=/opt/flutter
  -e LINGLONG_RELEASE_CONTAINER=1
  -v "$DOCKER_ROOT_DIR:$ROOT_DIR"
  -v "$DOCKER_CACHE_DIR/flutter-cache:/opt/flutter/bin/cache"
  -w "$ROOT_DIR"
)

# 自定义缓存可以在 checkout 目录之外，但仍须在同一任务工作区卷内。
if [[ -n "${GITEA_DOCKER_WORKSPACE:-}" && "$WORKSPACE_CACHE_ROOT" != "$ROOT_DIR/"* ]]; then
  docker_run_cmd+=(-v "$DOCKER_CACHE_DIR:$WORKSPACE_CACHE_ROOT")
fi

if [[ -n "$GIT_COMMON_DIR" && -d "$GIT_COMMON_DIR" ]]; then
  docker_git_common_dir="$(docker_mount_source "$GIT_COMMON_DIR")"
  docker_run_cmd+=(-v "$docker_git_common_dir:$GIT_COMMON_DIR")
fi

if [[ -n "$GIT_DIR_PATH" && -d "$GIT_DIR_PATH" && "$GIT_DIR_PATH" != "$GIT_COMMON_DIR" ]]; then
  docker_git_dir="$(docker_mount_source "$GIT_DIR_PATH")"
  docker_run_cmd+=(-v "$docker_git_dir:$GIT_DIR_PATH")
fi

if [[ -n "$DOCKER_PLATFORM" ]]; then
  docker_run_cmd+=(--platform "$DOCKER_PLATFORM")
fi

docker_run_cmd+=(
  "$IMAGE_TAG"
  # Keep Dockerfile ENV PATH entries for flutter/dart; login shells reset PATH on Debian.
  bash -c 'set -euo pipefail; mkdir -p "$HOME" "$PUB_CACHE"; git config --global --add safe.directory "$PWD"; git config --global --add safe.directory /opt/flutter; exec "$@"'
  _
  "$SCRIPT_PATH"
  --inner
  "$@"
)

exec "${docker_run_cmd[@]}"
