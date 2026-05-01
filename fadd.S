.syntax unified
.thumb
.fpu fpv5-sp-d16

.global fadd
.type fadd, %function

fadd:
    vadd.f32 s0, s0, s1
    bx      lr

.size fadd, . - fadd
