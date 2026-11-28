#include <sys/cons.h>
#include <stdarg.h>

const char* digits = "0123456789abcdef";

void putc(char c) {
    consoledev.cn_putc(&consoledev, c);
}

void puts(const char* s) {
    while (*s)
        putc(*s++);
}

void ltoa_p2(unsigned long n, int bits) {
    char buffer[sizeof(long) * 4];
    char* bufptr = &buffer[(sizeof(long) * 4) - 1];

    *bufptr = '\0';
    bufptr--;
    while (n) {
        *bufptr = digits[n & ((1 << bits) - 1)];
        bufptr--;
        n >>= bits;
    }

    puts(bufptr);
}

void printfk(const char *fmt,  ...) {

}