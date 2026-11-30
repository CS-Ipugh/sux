#ifndef _PROC_H
#define _PROC_H

#ifndef _KERN
#include <sys/machdef.h>
#else
#include "machdef.h"
#endif /*_KERN*/

struct syscall_args {
    int code;
    register_t args[8];
};

struct thread {

};

struct proc {
    struct externptr p_forw;
    struct externptr p_back;

    int p_pid;
};

#endif /*_PROC_H*/