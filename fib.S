    .text
    .syntax unified
    .thumb
    .global fib

fib:
    push {r4, r5, r6, lr}

    // n = 0 なら 0 を返す
    cmp r0, #0
    beq .Lreturn_zero

    // n = 1 なら 1 を返す
    cmp r0, #1
    ble .Lreturn_one

    // 元の n を保存
    mov r6, r0

    // r4 = fib(n - 1)
    subs r0, r6, #1
    bl fib
    mov r4, r0

    // r5 = fib(n - 2)
    subs r0, r6, #2
    bl fib
    mov r5, r0

    // r0 = fib(n - 1) + fib(n - 2)
    adds r0, r4, r5

    pop {r4, r5, r6, lr}
    bx lr
.Lreturn_zero:
    movs r0, #0
    pop {r4, r5, r6, lr}
    bx lr
.Lreturn_one:
    movs r0, #1
    pop {r4, r5, r6, lr}
    bx lr

