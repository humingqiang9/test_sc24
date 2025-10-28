section .data
    num1 dd 10      ; 定义第一个数
    num2 dd 20      ; 定义第二个数

section .bss
    result resd 1   ; 为结果预留空间

section .text
    global _start

_start:
    ; 将num1的值加载到eax寄存器
    mov eax, [num1]
    
    ; 将num2的值加载到ebx寄存器
    mov ebx, [num2]
    
    ; 计算和（eax = eax + ebx）
    add eax, ebx
    
    ; 将结果存储到result变量
    mov [result], eax
    
    ; 退出程序
    mov eax, 1      ; sys_exit系统调用号
    xor ebx, ebx    ; 退出状态
    int 0x80        ; 调用内核