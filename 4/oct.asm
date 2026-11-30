global _start

section .bss 
    buf resb 4
    

section .text
_start:
    mov al, 254     ; 11 111 110
    mov bl, al

    and bl, 0b111
    add bl, '0'

    mov cl, al
    shr cl, 3
    and cl, 0b111
    add cl, '0'

    mov dl, al
    shr dl, 6
    and dl, 0b111
    add dl, '0'

    mov [buf], dl
    mov [buf + 1], cl
    mov [buf + 2], dl
    mov [buf + 3], 10
    
    mov rax, 1
    mov rdi, 1
    mov rsi, buf
    mov rdx, 4
    syscall

    mov rax, 60
    mov rdi, 0
    syscall