// 应用私有数据边界。调用者只能提交应用身份和预览快照，不能指定任意路径。
#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace app_data {
/// 标识预览时看到的目录及文件元数据，不读取用户文件内容。
struct Item {
  std::string id, kind, stamp;
  int64_t bytes;
};

/// 空 ID 表示枚举历史目录，单应用入口只打开指定目录。
std::vector<Item> scan(const std::string& id);

/// 重新验证预览后移入当前用户的回收站，失败时禁止改为永久删除。
bool trash(const Item& item, bool installed);
}  // namespace app_data
