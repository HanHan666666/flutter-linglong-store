#include "my_application.h"

#ifdef __GLIBC__
#include <cstdlib>
#include <malloc.h>
#endif

namespace {

// 在任何线程和 GTK/Flutter 引擎初始化之前调优 glibc 分配器：
// 1. 限制多线程 arena 上限为 2，避免 Flutter io.worker / DartWorker / Mesa
//    跨线程分配释放产生数十个 64MB arena 碎片；
// 2. 固定 mmap 阈值为 128KB，阻止 glibc 动态把阈值抬高到 32MB，确保大图解码
//    和整包 JSON 等临时大块内存释放后立即 munmap 归还操作系统。
// 若外部通过环境变量显式指定，则尊重外部配置。
void configure_glibc_allocator() {
#ifdef __GLIBC__
  const char* arena_env = std::getenv("MALLOC_ARENA_MAX");
  if (arena_env == nullptr || *arena_env == '\0') {
    mallopt(M_ARENA_MAX, 2);
  }
  const char* mmap_env = std::getenv("MALLOC_MMAP_THRESHOLD_");
  if (mmap_env == nullptr || *mmap_env == '\0') {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
  }
#endif
}

}  // namespace

int main(int argc, char** argv) {
  configure_glibc_allocator();
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
