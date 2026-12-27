#!/usr/bin/env bash
# 应用私有数据扫描与回收站边界隔离单测入口。
#
# 独立于 Flutter 构建配置 linux/runner，只编译 app_data.cc 与 app_data_tests.cc，
# 在隔离的 /tmp 临时家目录内验证路径安全、指纹防篡改与回收站语义，
# 不接触真实用户数据或真实回收站。
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
build_dir="$repo_root/build/tmp/app-data-tests"

cmake -S "$repo_root/linux/runner" -B "$build_dir" \
  -DLINGLONG_BUILD_APP_DATA_TESTS=ON >/dev/null
cmake --build "$build_dir" --target linglong_store_app_data_tests >/dev/null

"$build_dir/linglong_store_app_data_tests"
