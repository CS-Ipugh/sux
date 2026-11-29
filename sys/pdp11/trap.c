#include <sys/machdef.h>
#include "io.h"

extern void vector_bus(void);
extern void vector_ill(void);
extern void vector_bpt(void);
extern void vector_iot(void);
extern void vector_pwr(void);
extern void vector_emt(void);
extern void vector_sys(void);
extern void vector_mmu(void);

void inittrap(void) {
    INSTALL_INTVEC(TRPBUS, vector_bus, PRIO(3));
    INSTALL_INTVEC(TRPILL, vector_ill, PRIO(3));
    INSTALL_INTVEC(TRPBPT, vector_bpt, PRIO(3));
    INSTALL_INTVEC(TRPIOT, vector_iot, PRIO(3));
    INSTALL_INTVEC(TRPPWR, vector_pwr, PRIO(7));
    INSTALL_INTVEC(TRPEMT, vector_emt, PRIO(3));
    INSTALL_INTVEC(TRPSYS, vector_sys, PRIO(2));
    INSTALL_INTVEC(TRPMMU, vector_mmu, PRIO(3));
    UNIBUS_WRITE_WORD(SSR0, 1 | (1 << 9));
}

void trap_bus(struct intstate* state) {
    halt();
}

void trap_ill(struct intstate* state) {
    halt();  
}

void trap_bpt(struct intstate* state) {
    halt();
}

void trap_iot(struct intstate* state) {
    halt();
}

void trap_pwr(struct intstate* state) {
    halt();
}

void trap_emt(struct intstate* state) {
    halt();
}

void trap_sys(struct intstate* state) {
    halt();
}

void trap_mmu(struct intstate* state) {
    halt();
}