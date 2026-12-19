section .text
    global _start

answer42:
    mov rax, 6
    imul rax, 7
    ret

fibonacci:
    xor rax, rax
    mov rcx, 1
    test rdi, rdi
    jz .done
.loop:
    lea rdx, [rax + rcx]
    mov rax, rcx
    mov rcx, rdx
    dec rdi
    jnz .loop
.done:
    ret

is_prime:
    cmp rdi, 2
    jl .not_prime
    mov rcx, 2
.loop:
    mov rax, rcx
    imul rax, rcx
    cmp rax, rdi
    jg .prime
    mov rax, rdi
    xor rdx, rdx
    div rcx
    test rdx, rdx
    jz .not_prime
    inc rcx
    jmp .loop
.prime:
    mov rax, 1
    ret
.not_prime:
    xor rax, rax
    ret

is_palindrome:
    xor rcx, rcx
    lea rdx, [rsi - 1]
.loop:
    cmp rcx, rdx
    jge .yes
    mov al, [rdi + rcx]
    cmp al, [rdi + rdx]
    jne .no
    inc rcx
    dec rdx
    jmp .loop
.yes:
    mov rax, 1
    ret
.no:
    xor rax, rax
    ret

factorial:
    mov rax, 1
.loop:
    cmp rdi, 1
    jle .done
    imul rax, rdi
    dec rdi
    jmp .loop
.done:
    ret

reverse_str:
    xor rcx, rcx
    lea rdx, [rsi - 1]
.loop:
    cmp rcx, rdx
    jge .done
    mov al, [rdi + rcx]
    mov r8b, [rdi + rdx]
    mov [rdi + rcx], r8b
    mov [rdi + rdx], al
    inc rcx
    dec rdx
    jmp .loop
.done:
    ret

bin_to_dec:
    xor rax, rax
.loop:
    movzx rcx, byte [rdi]
    test cl, cl
    jz .done
    shl rax, 1
    cmp cl, '1'
    jne .next
    inc rax
.next:
    inc rdi
    jmp .loop
.done:
    ret

sort_array:
    xor rcx, rcx
.outer:
    cmp rcx, rsi
    jge .done
    xor rdx, rdx
    mov r8, rsi
    sub r8, rcx
    dec r8
.inner:
    cmp rdx, r8
    jge .next_outer
    mov r9d, [rdi + rdx*4]
    mov r10d, [rdi + rdx*4 + 4]
    cmp r9d, r10d
    jle .noswap
    mov [rdi + rdx*4], r10d
    mov [rdi + rdx*4 + 4], r9d
.noswap:
    inc rdx
    jmp .inner
.next_outer:
    inc rcx
    jmp .outer
.done:
    ret

gcd:
    test rsi, rsi
    jz .done
.loop:
    mov rax, rdi
    xor rdx, rdx
    div rsi
    mov rdi, rsi
    mov rsi, rdx
    test rsi, rsi
    jnz .loop
.done:
    mov rax, rdi
    ret

guess_check:
    xor rax, rax
    cmp rdi, rsi
    jl .higher
    jg .lower
    ret
.higher:
    mov rax, -1
    ret
.lower:
    mov rax, 1
    ret

array_minmax:
    mov eax, [rdi]
    mov r8d, eax
    mov rcx, 1
.loop:
    cmp rcx, rsi
    jge .done
    mov r9d, [rdi + rcx*4]
    cmp r9d, eax
    cmovl eax, r9d
    cmp r9d, r8d
    cmovg r8d, r9d
    inc rcx
    jmp .loop
.done:
    mov rdx, r8
    ret

char_freq:
    xor rax, rax
.loop:
    movzx rcx, byte [rdi]
    test cl, cl
    jz .done
    cmp cl, sil
    jne .next
    inc rax
.next:
    inc rdi
    jmp .loop
.done:
    ret

c_to_f:
    imul rax, rdi, 9
    cqo
    mov rcx, 5
    idiv rcx
    add rax, 32
    ret

is_even:
    mov rax, rdi
    and rax, 1
    xor rax, 1
    ret

calc:
    cmp dl, '+'
    je .add
    cmp dl, '-'
    je .sub
    cmp dl, '*'
    je .mul
    cmp dl, '/'
    je .div
    xor rax, rax
    ret
.add:
    lea rax, [rdi + rsi]
    ret
.sub:
    mov rax, rdi
    sub rax, rsi
    ret
.mul:
    mov rax, rdi
    imul rax, rsi
    ret
.div:
    mov rax, rdi
    cqo
    idiv rsi
    ret

_start:
    call answer42
    mov rdi, rax
    mov rax, 60
    syscall
