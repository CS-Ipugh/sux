#include <sys/cons.h>
#include "machdef.h"

long memsize;

void startup(int memsz) {
    initovl();
    inittrap();
    initkw11();
    
    memsize = (long)memsz * 8192;
    
    if (consoledev.cn_probe(&consoledev) == 0) {
        consoledev.cn_init(&consoledev);
    }
}

