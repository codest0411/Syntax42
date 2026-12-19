    .syntax unified
    .arch armv7-a
    .text
    .global _start

answer42:
    mov r0, #6
    mov r1, #7
    mul r0, r0, r1
    bx lr

fibonacci:
    mov r1, #0
    mov r2, #1
    cmp r0, #0
    beq .Lfib_done
.Lfib_loop:
    add r3, r1, r2
    mov r1, r2
    mov r2, r3
    subs r0, r0, #1
    bne .Lfib_loop
.Lfib_done:
    mov r0, r1
    bx lr

@ r0 = dividend, r1 = divisor -> r0 = quotient, r1 = remainder
udiv_mod:
    mov r2, #0
.Ldiv_loop:
    cmp r0, r1
    blt .Ldiv_done
    sub r0, r0, r1
    add r2, r2, #1
    b .Ldiv_loop
.Ldiv_done:
    mov r1, r0
    mov r0, r2
    bx lr

is_prime:
    push {r4, r5, lr}
    cmp r0, #2
    blt .Lnot_prime
    mov r4, r0
    mov r5, #2
.Lprime_loop:
    mul r2, r5, r5
    cmp r2, r4
    bgt .Lprime_yes
    mov r0, r4
    mov r1, r5
    bl udiv_mod
    cmp r1, #0
    beq .Lnot_prime
    add r5, r5, #1
    b .Lprime_loop
.Lprime_yes:
    mov r0, #1
    pop {r4, r5, pc}
.Lnot_prime:
    mov r0, #0
    pop {r4, r5, pc}

is_palindrome:
    push {r4, lr}
    mov r2, #0
    sub r3, r1, #1
.Lpal_loop:
    cmp r2, r3
    bge .Lpal_yes
    ldrb r4, [r0, r2]
    ldrb r12, [r0, r3]
    cmp r4, r12
    bne .Lpal_no
    add r2, r2, #1
    sub r3, r3, #1
    b .Lpal_loop
.Lpal_yes:
    mov r0, #1
    pop {r4, pc}
.Lpal_no:
    mov r0, #0
    pop {r4, pc}

factorial:
    mov r1, #1
.Lfact_loop:
    cmp r0, #1
    ble .Lfact_done
    mul r1, r1, r0
    sub r0, r0, #1
    b .Lfact_loop
.Lfact_done:
    mov r0, r1
    bx lr

reverse_str:
    mov r2, #0
    sub r3, r1, #1
.Lrev_loop:
    cmp r2, r3
    bge .Lrev_done
    ldrb r12, [r0, r2]
    ldrb r1, [r0, r3]
    strb r1, [r0, r2]
    strb r12, [r0, r3]
    add r2, r2, #1
    sub r3, r3, #1
    b .Lrev_loop
.Lrev_done:
    bx lr

bin_to_dec:
    mov r1, #0
.Lbin_loop:
    ldrb r2, [r0], #1
    cmp r2, #0
    beq .Lbin_done
    lsl r1, r1, #1
    cmp r2, #'1'
    addeq r1, r1, #1
    b .Lbin_loop
.Lbin_done:
    mov r0, r1
    bx lr

sort_array:
    push {r4, r5, lr}
    mov r2, #0
.Lsort_outer:
    cmp r2, r1
    bge .Lsort_done
    mov r3, #0
    sub r4, r1, r2
    sub r4, r4, #1
.Lsort_inner:
    cmp r3, r4
    bge .Lsort_next
    ldr r5, [r0, r3, lsl #2]
    add r12, r3, #1
    ldr r12, [r0, r12, lsl #2]
    cmp r5, r12
    ble .Lsort_noswap
    str r12, [r0, r3, lsl #2]
    add r12, r3, #1
    str r5, [r0, r12, lsl #2]
.Lsort_noswap:
    add r3, r3, #1
    b .Lsort_inner
.Lsort_next:
    add r2, r2, #1
    b .Lsort_outer
.Lsort_done:
    pop {r4, r5, pc}

gcd:
    push {lr}
.Lgcd_loop:
    cmp r1, #0
    beq .Lgcd_done
    push {r1}
    bl udiv_mod
    mov r0, r1
    pop {r1}
    eor r0, r0, r1
    eor r1, r0, r1
    eor r0, r0, r1
    b .Lgcd_loop
.Lgcd_done:
    pop {pc}

guess_check:
    cmp r0, r1
    movlt r0, #-1
    movgt r0, #1
    moveq r0, #0
    bx lr

array_minmax:
    ldr r2, [r0]
    mov r3, r2
    mov r12, #1
.Lmm_loop:
    cmp r12, r1
    bge .Lmm_done
    ldr r4, [r0, r12, lsl #2]
    cmp r4, r2
    movlt r2, r4
    cmp r4, r3
    movgt r3, r4
    add r12, r12, #1
    b .Lmm_loop
.Lmm_done:
    mov r0, r2
    mov r1, r3
    bx lr

char_freq:
    mov r2, #0
.Lcf_loop:
    ldrb r3, [r0], #1
    cmp r3, #0
    beq .Lcf_done
    cmp r3, r1
    addeq r2, r2, #1
    b .Lcf_loop
.Lcf_done:
    mov r0, r2
    bx lr

c_to_f:
    push {lr}
    mov r1, #9
    mul r0, r0, r1
    mov r1, #5
    bl udiv_mod
    add r0, r0, #32
    pop {pc}

is_even:
    and r0, r0, #1
    eor r0, r0, #1
    bx lr

calc:
    push {lr}
    cmp r2, #'+'
    addeq r0, r0, r1
    beq .Lcalc_done
    cmp r2, #'-'
    subeq r0, r0, r1
    beq .Lcalc_done
    cmp r2, #'*'
    muleq r0, r0, r1
    beq .Lcalc_done
    cmp r2, #'/'
    bne .Lcalc_done
    bl udiv_mod
.Lcalc_done:
    pop {pc}

_start:
    bl answer42
    mov r7, #1
    svc #0
