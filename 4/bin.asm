global _start

section .bss 
    buf resb 9
    

section .text
_start:
mov al, 254
    lea rdi, [buf + 7]
    mov ecx, 8

.loop:
    mov bl, '0'
    shr al, 1               ; little bit goes to the CF 
    adc bl, 0
    mov [rdi], bl
    dec rdi
    dec ecx
    jnz .loop               ; ecx != 0 → loop

    mov byte [buf + 8], 10
    
    mov rax, 1
    mov rdi, 1
    mov rsi, buf
    mov rdx, 9
    syscall

    mov rax, 60
    mov rdi, 0
    syscall