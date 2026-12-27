// 使用完全隔离的家目录验证回收操作。真实用户数据与回收站均不参与测试。
#include "app_data.h"

#include <glib.h>
#include <unistd.h>

#include <cassert>
#include <filesystem>
#include <fstream>
#include <iostream>

namespace fs = std::filesystem;

namespace {
/// 确保测试目录在任何退出路径都被清理，不残留临时目录。
struct ScopedTempDir {
  explicit ScopedTempDir(fs::path dir) : path(std::move(dir)) {}
  ~ScopedTempDir() {
    std::error_code ec;
    fs::remove_all(path, ec);
  }
  fs::path path;
};
}  // namespace

int main() {
  char pattern[] = "/tmp/ll-trash-test-XXXXXX";
  const auto* path = mkdtemp(pattern);
  if (!path || geteuid() == 0) return 1;
  const ScopedTempDir cleanup{fs::path(path)};
  const fs::path& home = cleanup.path;
  const auto share = home / ".local/share";
  setenv("HOME", path, 1);
  setenv("XDG_DATA_HOME", share.c_str(), 1);
  if (home != g_get_home_dir() || share != g_get_user_data_dir()) return 2;

  const auto root = home / ".linglong";
  const auto app = root / "org.demo";
  const auto cache = app / "cache";
  const auto bin = share / "Trash";
  fs::create_directories(cache / "nested");
  fs::create_directories(app / "private");
  std::ofstream(app / "private/secret") << "protected";

  // 空目录和受保护的 private 目录不出现在扫描结果中。
  assert(app_data::scan("").empty());

  std::ofstream(cache / "nested/item") << "demo";
  fs::create_directory_symlink(app, root / "org.link");
  fs::create_directory_symlink(home, app / "config");
  assert(app_data::scan("../org.demo").empty());

  auto entries = app_data::scan("");
  assert(entries.size() == 1 && entries[0].bytes == 4);
  auto item = entries.front();

  // 目录内出现符号链接时拒绝扫描和回收。
  fs::create_symlink(app / "private/secret", cache / "link");
  assert(app_data::scan("org.demo").empty());
  assert(!app_data::trash(item, false));
  fs::remove(cache / "link");

  // 目录内出现硬链接时拒绝扫描和回收。
  fs::create_hard_link(app / "private/secret", cache / "hardlink");
  assert(app_data::scan("org.demo").empty());
  assert(!app_data::trash(item, false));
  fs::remove(cache / "hardlink");

  // 预览后内容发生变化时旧指纹必须被拒绝。
  std::ofstream(cache / "nested/item") << "changed";
  assert(!app_data::trash(item, false));
  item = app_data::scan("org.demo").at(0);

  // 回收站本身是符号链接时拒绝操作并保留原文件。
  fs::create_directories(share);
  fs::create_directory_symlink(home, bin);
  assert(!app_data::trash(item, false));
  assert(fs::exists(cache / "nested/item"));
  fs::remove(bin);

  // 已安装状态清缓存：原子交换出空缓存目录，且回收站记录可恢复原路径。
  assert(app_data::trash(item, true));
  assert(fs::is_empty(cache));
  assert(!app_data::trash(item, true));
  const auto info = fs::directory_iterator(bin / "info")->path();
  std::ifstream metadata(info);
  const std::string contents((std::istreambuf_iterator<char>(metadata)), {});
  assert(contents.find("Path=" + cache.string() + "\nDeletionDate=") !=
         std::string::npos);
  assert(fs::file_size(bin / "files" / info.stem() / "nested/item") == 7);

  // 已安装状态禁止清理非 cache 目录，卸载后允许清理且不影响 private。
  fs::create_directory(app / "data");
  std::ofstream(app / "data/test") << "data";
  item = app_data::scan("").at(0);
  assert(!app_data::trash(item, true));
  assert(app_data::trash(item, false));
  assert(!fs::exists(app / "data"));
  assert(fs::exists(app / "private/secret"));

  std::cout << "app data tests passed\n";
  return 0;
}
