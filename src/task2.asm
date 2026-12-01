%include "asm_io.inc"

segment .data
    msg1 db "Enter your name (less than 15 letters): ", 0
    msg2 db "Enter a number above 50 and below 100: ", 0
    msg3 db "Error: amount invalid, please try again", 0
    msg4 db "Welcome ", 0
    msg5 db "Name must contain 1 to 14 letters only; please try again", 0

segment .bss
    name resb 15
    amount resd 1
    length resd 1
    bool resd 1

segment .text
    global asm_main

asm_main:
    pusha

name_start:
    mov eax, msg1
    call print_string
    mov dword [length], 0
    mov dword [bool], 0

name_check:
    call read_char
    cmp al, 10
    je name_end

    cmp al, 'A'
    jb invalid_char
    cmp al, 'Z'
    jbe uppercase
    cmp al, 'a'
    jb invalid_char
    cmp al, 'z'
    ja invalid_char
    jmp store_char

uppercase:
    add al, 32

store_char:
    cmp dword [length], 14
    jae invalid_char
    mov ebx, [length]
    mov [name + ebx], al
    inc dword [length]
    jmp name_check

invalid_char:
    mov dword [bool], 1
    jmp name_check

name_end:
    mov ebx, [length]
    mov byte [name + ebx], 0
    cmp dword [bool], 0
    jne name_error
    cmp dword [length], 0
    je name_error
    jmp amount_start

name_error:
    mov eax, msg5
    call print_string
    call print_nl
    jmp name_start

amount_start:
    mov eax, msg2
    call print_string
    call read_int
    call print_nl
    mov [amount], eax

amount_check:
    mov eax, [amount]
    cmp eax, 50
    jle amount_error
    cmp eax, 100
    jge amount_error
    jmp loop_start

amount_error:
    mov eax, msg3
    call print_string
    call print_nl
    jmp amount_start

loop_start:
    mov eax, msg4
    call print_string
    mov eax, name
    call print_string
    call print_nl

    dec dword [amount]
    cmp dword [amount], 0
    jg loop_start

    popa
    mov eax, 0
    ret
