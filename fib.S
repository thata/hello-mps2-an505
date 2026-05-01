.syntax unified
.thumb
.global fib
fib:
    cmp     r0, #1
    bhi     1f
    bx      lr

1:
    movs    r1, #0
    movs    r2, #1

2:
    adds    r3, r1, r2
    mov     r1, r2
    mov     r2, r3
    subs    r0, r0, #1
    cmp     r0, #1
    bhi     2b

    mov     r0, r2
    bx      lr

