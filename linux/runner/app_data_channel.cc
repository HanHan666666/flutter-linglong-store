// 只跨线程传递自有值对象。Flutter 编解码和通道响应均留在 GTK 线程。
#include "app_data_channel.h"
#include "app_data.h"

namespace {
/// scan 接受应用 ID，trash 只接受扫描结果中已有的字段。
struct Request {
  app_data::Item item{};
  bool trash = false, installed = false, moved = false;
  std::vector<app_data::Item> items;
};

/// 目录可能很大，禁止在渲染或 GTK 事件线程统计大小。
void work(GTask* task, gpointer, gpointer data, GCancellable*) {
  auto* req = static_cast<Request*>(data);
  try {
    if (req->trash) req->moved = app_data::trash(req->item, req->installed);
    else req->items = app_data::scan(req->item.id);
    g_task_return_boolean(task, true);
  } catch (...) {
    g_task_return_boolean(task, false);
  }
}

/// 绝不向 Flutter 暴露任意文件名或用户文件内容。
void finish(GObject* source, GAsyncResult* result, gpointer) {
  auto* task = G_TASK(result);
  auto* req = static_cast<Request*>(g_task_get_task_data(task));
  g_autoptr(FlValue) value = nullptr;
  if (!g_task_propagate_boolean(task, nullptr)) {
    fl_method_call_respond_error(FL_METHOD_CALL(source), "unavailable", nullptr, nullptr, nullptr);
    return;
  }
  if (req->trash) {
    value = fl_value_new_bool(req->moved);
  } else {
    value = fl_value_new_list();
    for (const auto& item : req->items) {
      FlValue* row = fl_value_new_map();
      fl_value_set_string_take(row, "id", fl_value_new_string(item.id.c_str()));
      fl_value_set_string_take(row, "kind", fl_value_new_string(item.kind.c_str()));
      fl_value_set_string_take(row, "stamp", fl_value_new_string(item.stamp.c_str()));
      fl_value_set_string_take(row, "bytes", fl_value_new_int(item.bytes));
      fl_value_append_take(value, row);
    }
  }
  fl_method_call_respond_success(FL_METHOD_CALL(source), value, nullptr);
}

/// 仅允许两个固定操作，原生端另行校验 ID 和类别白名单。
void handle(FlMethodChannel*, FlMethodCall* call, gpointer) {
  auto* args = fl_method_call_get_args(call);
  auto field = [&](const char* key, FlValueType type) -> FlValue* {
    if (!args || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) return nullptr;
    auto* value = fl_value_lookup_string(args, key);
    return value && fl_value_get_type(value) == type ? value : nullptr;
  };
  const std::string method(fl_method_call_get_name(call));
  auto* id = field("id", FL_VALUE_TYPE_STRING);
  auto* kind = field("kind", FL_VALUE_TYPE_STRING);
  auto* stamp = field("stamp", FL_VALUE_TYPE_STRING);
  auto* bytes = field("bytes", FL_VALUE_TYPE_INT);
  auto* installed = field("installed", FL_VALUE_TYPE_BOOL);
  if (!id || (method != "scan" &&
      (method != "trash" || !kind || !stamp || !bytes || !installed))) {
    fl_method_call_respond_error(call, "arguments", nullptr, nullptr, nullptr);
    return;
  }
  auto* req = new Request();
  req->item.id = fl_value_get_string(id);
  if (method == "trash") {
    req->trash = true;
    req->item.kind = fl_value_get_string(kind);
    req->item.stamp = fl_value_get_string(stamp);
    req->item.bytes = fl_value_get_int(bytes);
    req->installed = fl_value_get_bool(installed);
  }
  g_autoptr(GTask) task = g_task_new(call, nullptr, finish, nullptr);
  g_task_set_task_data(task, req, [](gpointer data) { delete static_cast<Request*>(data); });
  g_task_run_in_thread(task, work);
}
}  // namespace

FlMethodChannel* app_data_channel_new(FlView* view) {
  auto* messenger = fl_engine_get_binary_messenger(fl_view_get_engine(view));
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  auto* channel = fl_method_channel_new(messenger, "linglong_store/app_data", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(channel, handle, nullptr, nullptr);
  return channel;
}
