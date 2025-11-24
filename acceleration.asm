section .data
    conversion_factor dq 0.27777777778

section .text
global compute_acceleration
compute_acceleration:
    push rbp
    mov rbp, rsp

    xor rcx, rcx          ; i = 0

.loop:
    cmp rcx, rdx
    jge .done

    mov rax, rcx
    imul rax, 24          ; 3 doubles * 8 bytes = 24

    vmovsd xmm1, [rdi + rax]         ; Vi
    vmovsd xmm2, [rdi + rax + 8]     ; Vf
    vmovsd xmm3, [rdi + rax + 16]    ; T

    vmovsd xmm4, [rel conversion_factor]

    vmulsd xmm1, xmm1, xmm4           ; Vi * conversion_factor
    vmulsd xmm2, xmm2, xmm4           ; Vf * conversion_factor

    vsubsd xmm5, xmm2, xmm1           ; Vf - Vi
    vdivsd xmm6, xmm5, xmm3           ; (Vf - Vi) / T

    cvtsd2si eax, xmm6                ; convert acceleration to int

    mov rbx, rcx
    imul rbx, 4
    mov [rsi + rbx], eax              ; store result

    inc rcx
    jmp .loop

.done:
    mov rsp, rbp
    pop rbp
    ret