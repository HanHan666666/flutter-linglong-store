// 在 GTK 主线程接收预览与回收请求，目录遍历由工作线程执行。
#pragma once
#include <flutter_linux/flutter_linux.h>

FlMethodChannel* app_data_channel_new(FlView* view);
