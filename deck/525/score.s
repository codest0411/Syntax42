.text
.globl score, fib, is_prime, factorial, gcd, is_even, c_to_f, guess_cmp, _start

score:
    movq    $6, %rax
    imulq   $7, %rax
    ret

fib:
    xorq    %rax, %rax
    movq    $1, %rcx
.Lfib_loop:
    testq   %rdi, %rdi
    jle     .Lfib_done
    leaq    (%rax,%rcx), %rdx
    movq    %rcx, %rax
    movq    %rdx, %rcx
    decq    %rdi
    jmp     .Lfib_loop
.Lfib_done:
    ret

is_prime:
    cmpq    $2, %rdi
    jl      .Lnot_prime
    movq    $2, %rcx
.Lprime_loop:
    movq    %rcx, %rax
    imulq   %rcx, %rax
    cmpq    %rdi, %rax
    jg      .Lprime_yes
    movq    %rdi, %rax
    cqto
    idivq   %rcx
    testq   %rdx, %rdx
    jz      .Lnot_prime
    incq    %rcx
    jmp     .Lprime_loop
.Lprime_yes:
    movq    $1, %rax
    ret
.Lnot_prime:
    xorq    %rax, %rax
    ret

factorial:
    movq    $1, %rax
    movq    $2, %rcx
.Lfact_loop:
    cmpq    %rdi, %rcx
    jg      .Lfact_done
    imulq   %rcx, %rax
    incq    %rcx
    jmp     .Lfact_loop
.Lfact_done:
    ret

gcd:
    movq    %rdi, %rax
.Lgcd_loop:
    testq   %rsi, %rsi
    jz      .Lgcd_done
    cqto
    idivq   %rsi
    movq    %rsi, %rax
    movq    %rdx, %rsi
    jmp     .Lgcd_loop
.Lgcd_done:
    ret

is_even:
    movq    %rdi, %rax
    andq    $1, %rax
    xorq    $1, %rax
    ret

c_to_f:
    imulq   $9, %rdi, %rax
    movq    $5, %rcx
    cqto
    idivq   %rcx
    addq    $32, %rax
    ret

guess_cmp:
    cmpq    %rsi, %rdi
    jl      .Lhigher
    jg      .Llower
    xorq    %rax, %rax
    ret
.Lhigher:
    movq    $-1, %rax
    ret
.Llower:
    movq    $1, %rax
    ret

_start:
    call    score
    movq    %rax, %rdi
    movq    $60, %rax
    syscall
