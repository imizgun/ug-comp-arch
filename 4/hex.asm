global _start

section .bss 
    buf resb 3
    

section .text
_start:
    mov al, 254     ; 11 111 110
    mov bl, al

    and bl, 0b1111
    add bl, '0'

    mov cl, al
    shr cl, 4
    and cl, 0b1111
    add cl, '0'

    mov [buf], cl
    mov [buf + 1], bl
    mov [buf + 2], 10
    
    mov rax, 1
    mov rdi, 1
    mov rsi, buf
    mov rdx, 4
    syscall

    mov rax, 60
    mov rdi, 0
    syscall