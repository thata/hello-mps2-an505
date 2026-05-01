#include <stdint.h>

extern int fib(int n);
extern float fadd(float a, float b);

#define UART0_BASE 0x40200000u

typedef struct {
    volatile uint32_t DATA;
    volatile uint32_t STATE;
    volatile uint32_t CTRL;
    volatile uint32_t INTSTATUS;
    volatile uint32_t BAUDDIV;
} UART;

#define UART0 ((UART *)UART0_BASE)
#define UART_CTRL_TX_EN (1u << 0)
#define UART_CTRL_RX_EN (1u << 1)

static void uart_init(void) {
    UART0->CTRL = UART_CTRL_TX_EN | UART_CTRL_RX_EN;
}

static void uart_putc(char c) {
    UART0->DATA = (uint32_t)c;
}

static void uart_puts(const char *s) {
    while (*s) {
        if (*s == '\n') {
            uart_putc('\r');
        }
        uart_putc(*s++);
    }
}

static void uart_print_int(int i) {
    char buffer[12]; // Enough for -2147483648 and null terminator
    int pos = 0;

    if (i < 0) {
        uart_putc('-');
        i = -i;
    }

    do {
        buffer[pos++] = '0' + (i % 10);
        i /= 10;
    } while (i > 0);

    // Reverse the buffer
    for (int j = pos - 1; j >= 0; j--) {
        uart_putc(buffer[j]);
    }
}

int main(void) {
    uart_init();

    uart_puts("Hello from QEMU mps2-an505 Cortex-M33!\n");

    // 整数演算を行うアセンブリ関数を呼び出す
    int result = fib(10);
    uart_print_int(result);
    uart_putc('\n');

    // 浮動小数点演算を行うアセンブリ関数を呼び出す
    float a = 3.8f;
    float b = 4.3f;
    float c = fadd(a, b);
    uart_print_int((int)c);
    uart_putc('\n');

    while (1) {
    }
}
