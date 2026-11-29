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
1:  cmp $\dovl, _curdovl
    beq 2f
    mov $\dovl, -(sp)
    jsr pc, _loadovld
    add $2, sp
2:  mov sp, -(sp)
    jsr pc, \handler
    add $2, sp
    cmp 0(sp), _curdovl
    beq 1f
    jsr pc, _loadovld
1:  add $2, sp
    cmp 0(sp), _curiovl
    beq 2f
    jsr pc, _loadovli
2:  add $2, sp
    mov (sp)+, r0
    mov (sp)+, r1
    mov (sp)+, r2
    mov (sp)+, r3
    mov (sp)+, r4
    mov (sp)+, r5
    rti
    .endm

    .text
    .even
    .extern _loadovld
    .extern _loadovli
    .extern _curiovl
    .extern _curdovl
    
    .extern _trap_bus
    .extern _trap_ill
    .extern _trap_bpt
    .extern _trap_iot
    .extern _trap_pwr
    .extern _trap_emt
    .extern _trap_sys
    .extern _trap_mmu
    
    .extern _tx_interrupt
    .extern _rx_interrupt
    .extern _clk_interrupt

    vector _vector_bus, _trap_bus, 0, 0
    vector _vector_ill, _trap_ill, 0, 0
    vector _vector_bpt, _trap_bpt, 0, 0
    vector _vector_iot, _trap_iot, 0, 0
    vector _vector_pwr, _trap_pwr, 0, 0
    vector _vector_emt, _trap_emt, 0, 0
    vector _vector_sys, _trap_sys, 0, 0
    vector _vector_mmu, _trap_mmu, 0, 0
    
    vector _vector_tx, _tx_interrupt, 0, 0
    vector _vector_rx, _rx_interrupt, 0, 0
    vector _vector_clk, _clk_interrupt, 0, 0

    .data
    .even
    .globl _tempstkbottom
    .globl _tempstktop
_tempstackswtch:
    .skip 32*2
_tempstktop:
