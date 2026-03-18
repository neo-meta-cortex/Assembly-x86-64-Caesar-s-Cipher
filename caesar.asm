;                        neo-meta-cortex
;
;                CEASAR' S CIPHER IN ASSEMBLY x86 64
;
;                        neo-meta-cortex
%define SHIFT 3
%define MAXX 256 ; max input

section .data
    fmt_enter_text db "Enter text to cipher:", 10, 0
    fmt_ciphered db "Encrypted: %s", 10, 0

section .bss
    input_buf resb MAXX
    output_buf resb MAXX

section .text
    global main
    extern printf, fgets, stdin

ccipher:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    sub rsp, 8 ; align rsp to call printf/scanf
    mov r12, rdi ;move input and output buffer to r12/r13 so they will not get overwritten
    mov r13, rsi

.loop:
    xor ebx, ebx ;clear ebx
    mov bl, byte [r12] ;mov one byte from string
    cmp bl, 0 ;check if we reched the null
    je .done
    ;ACII characters are 65-90 for upper
    ;97-122 for lower letters
    cmp bl, 'A'
    jb .check_lower ;
    cmp bl, 'Z'
    ja .check_lower ; check if they are in the 65-90 range or jump to check_lower
    sub bl, 'A' ;convert A to 0 so we can modulo with 26 later for last letters of alphabet
    add bl, SHIFT
    mov al, bl
    xor ah, ah
    mov cl, 26
    div cl
    mov bl, ah
    add bl, 'A'
    jmp .write

.check_lower:
    cmp bl, 'a' ;again same as uppercase
    jb .write ;only exception is we print ASCII characters imideately
    cmp bl, 'z' ;since thery arent either upper or lower case eg. hyphens and commas
    ja .write
    sub bl, 'a'
    add bl, SHIFT
    mov al, bl
    xor ah, ah
    mov cl, 26
    div cl
    mov bl, ah
    add bl, 'a'
    jmp .write

.write:
    mov byte[r13], bl ;save bl
    inc r12 ;move pointers forward by 1 byte
    inc r13
    jmp .loop

.done:
    mov byte [r13], 0 ;write a zero because the output string is null terminated
    add rsp, 8 ;undo sub rsp, 8
    pop r13 ;restore registers
    pop r12
    pop rbx
    pop rbp
    ret

main:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8

    lea rdi, fmt_enter_text
    xor eax, eax
    call printf

;scanf created issues use fgets instead
    mov rdx, [stdin]
    lea rdi, input_buf
    mov rsi, MAXX
    call fgets
    lea rbx, input_buf

.strip: ;strip unused bytes at the end of the string
    cmp byte [rbx], 0 
    je .stripped
    cmp byte [rbx], 10
    je .found_nl
    inc rbx
    jmp .strip
.found_nl: ;find new line aka end of string
    mov byte [rbx], 0
.stripped:

    lea rdi, input_buf
    lea rsi, output_buf
    call ccipher

    lea rdi, fmt_ciphered
    lea rsi, output_buf
    xor eax, eax
    call printf

    xor eax, eax
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret
