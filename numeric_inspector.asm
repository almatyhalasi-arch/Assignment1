default rel

section .data
    ; Part A VALUE
    byte_value    db 0x2A
    word_value    dw 0x1234
    dword_value   dd 0x12345678
    qword_value   dq 0x1122334455667788
    first_number  dq 125
    second_number dq 8
    signed_number dq -37
    MULTIPLIER    equ 3
section .bss
    ; Part B AND Part C 
    section .bss
    ; Part B：用来保存加载后数值的变量
    saved_byte     resq 1
    saved_word     resq 1
    saved_dword    resq 1
    saved_qword    resq 1
    saved_first    resq 1
    saved_second   resq 1

    ; Part C：用来保存算术运算结果的变量
    sum_result     resq 1
    sub_result     resq 1
    mul_result     resq 1
    div_quotient   resq 1
    div_remainder  resq 1
    signed_sum     resq 1

section .text
    global main

main:
    mov rbp, rsp; for correct debugging
    ; Part B 和 Part C 的指令写这里
    ; Part B
        
    movzx rax, byte [byte_value]
    mov   [saved_byte], rax

    movzx rax, word [word_value]
    mov   [saved_word], rax

    mov   eax, dword [dword_value]
    mov   [saved_dword], rax

    mov   rax, [qword_value]
    mov   [saved_qword], rax

    mov   rax, [first_number]
    mov   [saved_first], rax

    mov   rax, [second_number]
    mov   [saved_second], rax
    
        ; --- Part C: 
    ; 1. Addition: 125 + 8 = 133
    mov  rax, [first_number]
    add  rax, [second_number]
    mov  [sum_result], rax

    ; 2. Subtraction: 125 - 8 = 117
    mov  rax, [first_number]
    sub  rax, [second_number]
    mov  [sub_result], rax

    ; 3. Multiplication: 125 * 8 = 1000
    mov  rax, [first_number]
    imul rax, [second_number]
    mov  [mul_result], rax

    ; 4. Unsigned Division: 125 / 8 -> Quotient: 15, Remainder: 5
    mov  rax, [first_number]
    xor  rdx, rdx               ; 清零 rdx（DIV 必须步骤）
    div  qword [second_number]  ; rax = 商(15), rdx = 余数(5)
    mov  [div_quotient], rax
    mov  [div_remainder], rdx

    ; 5. Signed Addition: -37 + 8 = -29
    mov  rax, [signed_number]
    add  rax, [second_number]
    mov  [signed_sum], rax
    

    ; 程序正常结束（返回 0）
    xor eax, eax
    ret