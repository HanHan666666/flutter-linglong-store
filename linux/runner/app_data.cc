// 仅允许普通用户访问玲珑明确分配的私有目录。所有子路径均从已打开的
// 目录描述符向下解析，拒绝符号链接、绑定挂载及非本用户文件。
#include "app_data.h"

#include <dirent.h>
#include <fcntl.h>
#include <glib.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <unistd.h>

#include <algorithm>
#include <cerrno>
#include <cstdio>
#include <cstring>
#include <memory>
#include <stdexcept>

namespace app_data {
namespace {
/// 仅纳入约定的私有数据根。private 下可能有密钥，app.yaml 也不参与清理。
constexpr const char* kKinds[] = {"cache", "config", "state", "data"};

/// 限定单个路径段，排除控制字符和点路径。
bool valid_id(const std::string& id) {
  return !id.empty() && id.size() <= 255 && g_ascii_isalnum(id.front()) &&
         id.find_first_not_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
                              "0123456789._-") == std::string::npos;
}

/// 保持父目录固定，异常退出也关闭文件描述符。
struct Fd {
  explicit Fd(int value) : fd(value) {}
  ~Fd() { if (fd >= 0) close(fd); }
  Fd(const Fd&) = delete;
  int fd;
};

/// Debian 10 构建头文件早于 openat2。沿用 Linux 稳定 ABI，旧内核不降级路径保护。
int child(int parent, const char* name, bool directory = true) {
#if defined(SYS_openat2)
  constexpr long number = SYS_openat2;
#elif defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__) || defined(__riscv)
  constexpr long number = 437;
#else
  errno = ENOSYS;
  return -1;
#endif
#if defined(SYS_openat2) || defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__) || defined(__riscv)
  // RESOLVE_BENEATH | RESOLVE_NO_SYMLINKS | RESOLVE_NO_XDEV。
  const uint64_t how[] = {static_cast<uint64_t>(O_CLOEXEC |
      (directory ? O_RDONLY | O_DIRECTORY : O_PATH)), 0, 0x0d};
  return syscall(number, parent, name, how, sizeof(how));
#endif
}

/// 目录须归本人所有，其他用户不能替换子项。
bool trusted(int fd, struct stat& st) {
  return fstat(fd, &st) == 0 && st.st_uid == geteuid() &&
         !(st.st_mode & S_IWOTH);
}

/// 只通过目录描述符枚举，避免递归时重新拼接绝对路径。
template <class Visitor>
bool visit(int fd, Visitor visitor) {
  const int dup_fd = dup(fd);
  if (dup_fd < 0) return false;
  DIR* raw_dir = fdopendir(dup_fd);
  if (!raw_dir) {
    close(dup_fd);
    return false;
  }
  std::unique_ptr<DIR, int(*)(DIR*)> dir(raw_dir, closedir);
  for (;;) {
    errno = 0;
    auto* entry = readdir(dir.get());
    if (!entry) return errno == 0;
    const std::string name(entry->d_name);
    if (name != "." && name != ".." && !visitor(name)) return false;
  }
}

/// 聚合文件逻辑大小，同时记录目录身份及每项变更时间，防止旧预览清理新数据。
bool measure(int fd, int depth, int64_t& bytes, GChecksum* hash) {
  struct stat st{};
  if (depth > 80 || !trusted(fd, st)) return false;
  const int64_t fields[] = {static_cast<int64_t>(st.st_ino),
                            static_cast<int64_t>(st.st_dev), st.st_size,
                            st.st_ctim.tv_sec, st.st_ctim.tv_nsec};
  g_checksum_update(hash, reinterpret_cast<const guchar*>(fields), sizeof(fields));
  if (S_ISREG(st.st_mode)) {
    if (st.st_nlink != 1 || st.st_size > INT64_MAX - bytes) return false;
    bytes += st.st_size;
    return true;
  }
  if (!S_ISDIR(st.st_mode)) return false;
  const Fd dir(openat(fd, ".", O_RDONLY | O_DIRECTORY | O_CLOEXEC));
  return dir.fd >= 0 && visit(dir.fd, [&](const std::string& name) {
    const Fd file(child(fd, name.c_str(), false));
    g_checksum_update(hash, reinterpret_cast<const guchar*>(name.data()), name.size());
    return file.fd >= 0 && measure(file.fd, depth + 1, bytes, hash);
  });
}

/// 相同的规则用于预览与执行复核。不完整的统计不能作为清理依据。
Item inspect(int app, const std::string& id, const std::string& kind) {
  Item result{id, kind, "", 0};
  const Fd dir(child(app, kind.c_str()));
  if (dir.fd < 0) return result;
  g_autoptr(GChecksum) hash = g_checksum_new(G_CHECKSUM_SHA256);
  if (measure(dir.fd, 0, result.bytes, hash) && result.bytes > 0)
    result.stamp = g_checksum_get_string(hash);
  return result;
}

/// 仅使用当前用户的真实家目录，拒绝 root 和被重定向的家目录。
int home_dir() {
  const char* home = g_get_home_dir();
  if (geteuid() == 0 || !home || *home != '/') return -1;
  const int fd = open(home, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
  struct stat st{};
  if (fd >= 0 && trusted(fd, st)) return fd;
  if (fd >= 0) close(fd);
  return -1;
}

/// 按 Freedesktop 规范仅支持家目录内同卷回收站。无法安全访问时保留原数据。
int trash_dir(int home) {
  const std::string prefix = std::string(g_get_home_dir()) + "/";
  std::string data(g_get_user_data_dir());
  if (data.compare(0, prefix.size(), prefix) != 0) return -1;
  data = data.substr(prefix.size()) + "/Trash";
  const char* first = data.c_str();
  if (data == ".linglong" || data.rfind(".linglong/", 0) == 0) return -1;
  Fd current(dup(home));
  g_auto(GStrv) parts = g_strsplit(first, "/", -1);
  for (auto part = parts; *part; ++part) {
    if (!**part || !strcmp(*part, ".") || !strcmp(*part, "..")) return -1;
    if (mkdirat(current.fd, *part, 0700) != 0 && errno != EEXIST) return -1;
    const int next = child(current.fd, *part);
    close(current.fd);
    current.fd = next;
    struct stat st{};
    if (!trusted(current.fd, st)) return -1;
  }
  return dup(current.fd);
}
}  // namespace

std::vector<Item> scan(const std::string& id) {
  std::vector<Item> items;
  const Fd home(home_dir());
  struct stat st{};
  if (home.fd < 0) throw std::runtime_error("home");
  const Fd root(child(home.fd, ".linglong"));
  if (root.fd < 0 && errno == ENOENT) return items;
  if (!trusted(root.fd, st)) throw std::runtime_error("root");
  auto collect = [&](const std::string& key) {
    if (!valid_id(key)) return true;
    const Fd app(child(root.fd, key.c_str()));
    if (!trusted(app.fd, st)) return true;
    for (auto kind : kKinds) {
      auto item = inspect(app.fd, key, kind);
      if (!item.stamp.empty()) items.push_back(item);
    }
    return true;
  };
  if (!id.empty()) collect(id);
  else if (!visit(root.fd, collect)) throw std::runtime_error("scan");
  return items;
}

bool trash(const Item& item, bool installed) {
  if (!valid_id(item.id) || item.stamp.empty() ||
      std::find(std::begin(kKinds), std::end(kKinds), item.kind) == std::end(kKinds) ||
      (installed && item.kind != "cache")) return false;
  const Fd home(home_dir());
  if (home.fd < 0) return false;
  const Fd root(child(home.fd, ".linglong"));
  const Fd app(child(root.fd, item.id.c_str()));
  struct stat st{};
  if (!trusted(root.fd, st) || !trusted(app.fd, st)) return false;
  const auto current = inspect(app.fd, item.id, item.kind);
  if (current.stamp != item.stamp || current.bytes != item.bytes) return false;
  const Fd bin(trash_dir(home.fd));
  if (bin.fd < 0) return false;
  for (auto name : {"info", "files"}) {
    if (mkdirat(bin.fd, name, 0700) != 0 && errno != EEXIST) return false;
  }
  const Fd info(child(bin.fd, "info")), files(child(bin.fd, "files"));
  if (!trusted(info.fd, st) || !trusted(files.fd, st)) return false;

  // 先独占写入可恢复的原始位置，失败时只撤销本次新建的元数据。
  g_autofree char* uuid = g_uuid_string_random();
  const auto key = item.id.substr(0, 128) + "-" + item.kind + "-" + uuid;
  const auto meta = key + ".trashinfo";
  const Fd record(openat(info.fd, meta.c_str(),
                         O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, 0600));
  if (record.fd < 0) return false;
  const auto path = std::string(g_get_home_dir()) + "/.linglong/" + item.id + "/" + item.kind;
  g_autofree char* escaped = g_uri_escape_string(path.c_str(), "/", false);
  g_autoptr(GDateTime) now = g_date_time_new_now_local();
  g_autofree char* date = g_date_time_format(now, "%Y-%m-%dT%H:%M:%S");
  const auto text = std::string("[Trash Info]\nPath=") + escaped + "\nDeletionDate=" + date + "\n";
  if (write(record.fd, text.data(), text.size()) == static_cast<ssize_t>(text.size()) &&
      fsync(record.fd) == 0) {
    // 已安装时原子交换空缓存目录，保持玲珑下次启动的私有挂载规则。
    if (!installed || mkdirat(files.fd, key.c_str(), 0700) == 0) {
      if (renameat2(app.fd, item.kind.c_str(), files.fd, key.c_str(),
                    installed ? RENAME_EXCHANGE : RENAME_NOREPLACE) == 0) return true;
      if (installed) unlinkat(files.fd, key.c_str(), AT_REMOVEDIR);
    }
  }
  unlinkat(info.fd, meta.c_str(), 0);
  return false;
}
}  // namespace app_data
