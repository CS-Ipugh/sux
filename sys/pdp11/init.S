#include <sys/machdef.h>
    .text
    .even
    .globl _pdp11_entry
    .extern _startup
/*
 *  -BOOT STATE-
 *  we start in kernel mode, I/O page mapped to page 7 (0 inclusive), stack mapped to page 6
 *  stack page must be an empty page right after the end of the kernel
 *  the kernel should be loaded contiguously at the start of memory, as we use all the memory after the stack page
 *  -REGISTER STATE-
 *  R0 - size of memory in 8KB increments, 0 to auto-detect
 *  SP - 160000/0xE000
 */
_pdp11_entry:
    cmp $0, r0 
    bne 1f
    movb @$LOWSZ+1, r0
1:
    mov r0, -(sp)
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