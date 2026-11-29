#include <sys/machdef.h>
    .text
    .even
    .globl _pdp11_entry
    .extern _startup
/*
 *  -BOOT STATE-
 * we start in kernel mode, I/O page mapped to page 7, stack mapped to page 6
 * stack page must be an empty page right after the end of the kernel
 */
_pdp11_entry:
    jsr pc, _startup
.loop:
    jsr pc, _wait
    br .loop

    .globl _wait
_wait:
    spl $0
    wait
    rts pc

    .globl _halt
_halt:
    halt

    .data
    .even
    .globl _vecbase
_vecbase:
    .skip 512