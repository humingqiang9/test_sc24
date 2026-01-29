section .data
    hello db 'Hello', 0

section .text
    global _start

_start:
    ; Write 'Hello' to stdout
    mov eax, 4          ; sys_write syscall
    mov ebx, 1          ; stdout file descriptor
    mov ecx, hello      ; message address
    mov edx, 5          ; message length
    int 0x80            ; call kernel

    ; Exit program
    mov eax, 1          ; sys_exit syscall
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel
