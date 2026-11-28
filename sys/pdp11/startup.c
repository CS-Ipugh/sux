#include <sys/cons.h>
#include "machdef.h"

void startup(void) {
    initovl();
    initkw11();
    if (consoledev.cn_probe(&consoledev) == 0) {
        consoledev.cn_init(&consoledev);
    }
}

