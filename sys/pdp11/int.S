    .macro vector name, handler, iovl, dovl
    .globl \name
\name:
    mov r5, -(sp)
    mov r4, -(sp)
    mov r3, -(sp)
    mov r2, -(sp)
    mov r1, -(sp)
    mov r0, -(sp)
    mov _curiovl, -(sp)
    mov _curdovl, -(sp)

    cmp $\iovl, _curiovl
    beq 1f
    mov $\iovl, -(sp)
    jsr pc, _loadovli
    add $2, sp
1:
    cmp $\dovl, _curdovl
    beq 2f
    mov $\dovl, -(sp)
    jsr pc, _loadovld
    add $2, sp
2:
    mov sp, -(sp)
    jsr pc, \handler
    add $2, sp

    cmp 0(sp), _curdovl
    beq 1f
    jsr pc, _loadovld
1:
    add $2, sp
    cmp 0(sp), _curiovl
    beq 2f
    jsr pc, _loadovli
2:
    add $2, sp
    mov (sp)+, r0
    mov (sp)+, r1
    mov (sp)+, r2
    mov (sp)+, r3
    mov (sp)+, r4
    mov (sp)+, r5
    rti
    .endm

    .even
    .text
    .extern _loadovld
    .extern _loadovli
    .extern _curiovl
    .extern _curdovl
    .extern _tx_interrupt
    .extern _rx_interrupt
    .extern _clk_interrupt

    vector _vector_tx, _tx_interrupt, 0, 0
    vector _vector_rx, _rx_interrupt, 0, 0
    vector _vector_clk, _clk_interrupt, 0, 0