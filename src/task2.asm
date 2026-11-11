%include "asm_io.inc"

segment .data
    msg1 db "Enter your name: ", 0 
    msg2 db "Enter a number above 50 and below 100", 0
    msg3 db "error amount invalid" , 0
    msg4 db "welcome ", 0
    msg5 db "", 0

segment .bss
    name resb 100 ; storing the name
    amount resd 1 ; storing the amount
    segment .text
        global asm_main
    asm_main:
        pusha
        mov eax, msg1 ; pointing to enter name string
        call print_string
        call read_int ; stores the user input
        call print_nl
        mov [name], eax

        mov eax, msg2 ; point to the second message
        call print_string ; prints the second message
        call read_int ; stores the user input
        call print_nl
        mov [amount], eax

        cmp eax, 50
        jl error
        cmp eax, 100
        jge error
        jmp loop_start

    error:
        mov eax, msg3 ; point to the error message
        call print_string
        call print_nl
        jmp asm_main


    loop_start:
        mov eax, [name]
        call print_string
        mov eax, msg4
        call print_string
        call print_nl  

        mov eax, [amount]
        sub eax, 1
        mov [amount], eax

        cmp eax, 0
        jge loop_start,
        
        popa
        mov eax, 0
        ret

