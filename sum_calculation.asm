section .data
    num1 dd 15          ; 第一个数字
    num2 dd 25          ; 第二个数字
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将第一个数字加载到EAX寄存器
    mov eax, [num1]
    
    ; 将第二个数字加载到EBX寄存器
    mov ebx, [num2]
    
    ; 将两个数相加，结果存储在EAX寄存器中
    add eax, ebx
    
    ; 将结果存储到内存中
    mov [result], eax

    ; 程序退出
    mov ebx, 0          ; 退出码
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核