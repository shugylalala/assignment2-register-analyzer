; register_analyzer.asm - NASM x86-64 (SASM, x64 mode)
default rel

section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
    numbers     dq 10, 20, 30, 40, 50
    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    stored_value    resq 1      ; register-indirect result
    direct_result   resq 1
    indexed_result  resq 1
    second_result   resq 1
    third_result    resq 1
    fifth_result    resq 1
    zf_flags        resq 1      ; saved RFLAGS copies
    cf_sf_flags     resq 1
    of_flags        resq 1
    and_result      resb 1
    or_result       resb 1
    xor_result      resb 1
    not_result      resb 1

section .text
global main

main:
    mov rbp, rsp                ; lets SASM debug correctly

; ---------- 1. Register assignment ----------
    mov rax, [value_a]          ; RAX = 100
    mov rbx, [value_b]          ; RBX = 250
    mov rcx, [value_c]          ; RCX = 500
    mov al, [byte_data]         ; replaces only the low byte of RAX
    mov dx, [word_data]         ; DX = 0x1234, so DH = 0x12, DL = 0x34

; ---------- 1. Register relationships ----------
    mov rax, 0x123456789ABCDEF0 ; EAX=9ABCDEF0 AX=DEF0 AH=DE AL=F0
    mov al, 0x55                ; RAX = 123456789ABCDE55
    mov ax, 0x1122              ; RAX = 123456789ABC1122
    mov eax, 0xAABBCCDD         ; RAX = 00000000AABBCCDD (upper half cleared)

    mov rbx, 0x1111222233334444 ; EBX=33334444 BX=4444 BH=44 BL=44
    mov bl, 0xAA                ; RBX = 11112222333344AA
    mov bh, 0xBB                ; RBX = 111122223333BBAA

    mov rcx, 0x5555666677778888 ; ECX=77778888 CX=8888 CH=88 CL=88
    mov cx, 0x9999              ; RCX = 5555666677779999

    mov rdx, 0xAAAABBBBCCCCDDDD ; EDX=CCCCDDDD DX=DDDD DH=DD DL=DD
    mov edx, 0x12345678         ; RDX = 0000000012345678

; ---------- Stack pointer demonstration ----------
    push rax                    ; RSP decreases by 8
    pop rax                     ; RSP increases by 8

; ---------- 2A. Register and immediate addressing ----------
    mov rax, rbx                ; register -> register
    mov rcx, 100                ; immediate (decimal)
    mov rdx, 0x1234             ; immediate (hexadecimal)

; ---------- 2B. Memory addressing ----------
    mov rax, [numbers]          ; direct: 10
    mov [direct_result], rax

    lea rbx, [numbers]          ; RBX = address of the array
    mov rax, [rbx]              ; register indirect: 10
    mov [stored_value], rax

    mov rcx, 2                  ; index
    mov rax, [rbx + rcx*8]      ; based-indexed: numbers[2] = 30
    mov [indexed_result], rax

    mov rax, [rbx + 8]          ; displacement: numbers[1] = 20
    mov [second_result], rax

    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8]  ; base+index*scale+disp: numbers[2] = 30
    mov [third_result], rax

    mov rcx, 3
    mov rax, [rbx + rcx*8 + 8]  ; numbers[4] = 50
    mov [fifth_result], rax

; ---------- 3. Processor flags ----------
    mov rax, 25
    sub rax, 25                 ; BREAKPOINT on next line: ZF=1
    pushfq                      ; pushfq/pop do not change the flags
    pop qword [zf_flags]

    mov ax, 3
    sub ax, 5                   ; BREAKPOINT on next line: AX=FFFE, CF=1, SF=1
    pushfq
    pop qword [cf_sf_flags]

    mov al, 127
    add al, 1                   ; BREAKPOINT on next line: AL=80, OF=1, SF=1
    pushfq
    pop qword [of_flags]

; ---------- 4. Bitwise operations ----------
    mov al, [bit_a]
    and al, [bit_b]             ; 0x0C
    mov [and_result], al

    mov al, [bit_a]
    or al, [bit_b]              ; 0x3F
    mov [or_result], al

    mov al, [bit_a]
    xor al, [bit_b]             ; 0x33
    mov [xor_result], al

    mov al, [bit_a]
    not al                      ; 0xC3, flags unchanged
    mov [not_result], al

    xor eax, eax                ; return 0
    ret
