; numeric_inspector.asm
; x86-64 NASM program for SASM: data declarations, MOV/MOVZX transfers,
; unsigned arithmetic (ADD, SUB, IMUL, DIV), and signed addition.

section .data
    ; Required initial variables
    byte_value    db  0x2A                  ; 1 byte:  42 decimal
    word_value    dw  0x1234                ; 2 bytes: 4660 decimal
    dword_value   dd  0x12345678            ; 4 bytes: 305419896 decimal
    qword_value   dq  0x1122334455667788    ; 8 bytes: little-endian 88 77 66 55 44 33 22 11
    first_number  dq  125                   ; 8 bytes: unsigned/general operand 1
    second_number dq  8                     ; 8 bytes: unsigned/general operand 2
    signed_number dq  -37                   ; 8 bytes: signed two's complement (-37)

    ; Assembler constant (does not occupy memory)
    MULTIPLIER    equ 3

section .bss
    ; Copies of loaded values stored in memory for inspection
    copy_byte     resq 1
    copy_word     resq 1
    copy_dword    resq 1
    copy_qword    resq 1
    copy_first    resq 1
    copy_second   resq 1

    ; Arithmetic results stored in memory
    res_add       resq 1                    ; 125 + 8 = 133
    res_sub       resq 1                    ; 125 - 8 = 117
    res_imul      resq 1                    ; 125 * 8 = 1000
    res_div_quot  resq 1                    ; 125 / 8 -> quotient 15
    res_div_rem   resq 1                    ; 125 % 8 -> remainder 5
    res_signed    resq 1                    ; -37 + 8 = -29

section .text
    global main

main:
    mov rbp, rsp; for correct debugging
    ; --- Part B: Load values into 64-bit registers (MOV and MOVZX) ---
    movzx rax, byte [byte_value]            ; Zero-extend 1-byte value into RAX (0x2A)
    mov   [copy_byte], rax                  ; Store from register to memory

    movzx rbx, word [word_value]            ; Zero-extend 2-byte value into RBX (0x1234)
    mov   [copy_word], rbx

    mov   ecx, [dword_value]                ; Load 32-bit dword into ECX (zero-extends upper 32 bits of RCX)
    mov   [copy_dword], rcx

    mov   rdx, [qword_value]                ; Load 64-bit qword into RDX
    mov   [copy_qword], rdx

    mov   r8,  [first_number]               ; Load first_number (125) into R8
    mov   [copy_first], r8

    mov   r9,  [second_number]              ; Load second_number (8) into R9
    mov   [copy_second], r9

    ; --- Part C: Basic Arithmetic Operations ---
    ; 1. Addition: 125 + 8 = 133
    mov   rax, [first_number]
    add   rax, [second_number]
    mov   [res_add], rax

    ; 2. Subtraction: 125 - 8 = 117
    mov   rax, [first_number]
    sub   rax, [second_number]
    mov   [res_sub], rax

    ; 3. Multiplication (IMUL): 125 * 8 = 1000
    mov   rax, [first_number]
    imul  rax, [second_number]
    mov   [res_imul], rax

    ; 4. Unsigned Division (DIV): 125 / 8 -> quotient = 15, remainder = 5
    xor   rdx, rdx                          ; Clear RDX so RDX:RAX holds 128-bit dividend
    mov   rax, [first_number]               ; RAX = 125
    mov   rcx, [second_number]              ; RCX = 8 (divisor)
    div   rcx                               ; RAX = quotient (15), RDX = remainder (5)
    mov   [res_div_quot], rax
    mov   [res_div_rem], rdx

    ; 5. Signed Arithmetic: signed_number (-37) + second_number (8) = -29
    mov   rax, [signed_number]
    add   rax, [second_number]
    mov   [res_signed], rax

    ; Normal return for main in x86-64
    xor   rax, rax
    ret