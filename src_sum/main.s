.global _start

.section .rodata
promp_a:    .ascii "Input a: "
.equ promp_a_len, . - promp_a
promp_b:    .ascii "Input b: "
.equ promp_b_len, . - promp_b
result:     .ascii "Sum: "
.equ result_len, . - result
nl:         .ascii "\n"
.equ nl_len, . - nl

.section .bss
buf:        .skip 16

.text
_start:
    leaq    promp_a(%rip), %rsi
    movl    $promp_a_len, %edx
    call    print
    call    read_num
    movl    %eax, %r12d

    leaq    promp_b(%rip), %rsi
    movl    $promp_b_len, %edx
    call    print
    call    read_num
    movl    %eax, %esi
    movl    %r12d, %edi
    call    sum
    movl    %eax, %r12d

    leaq    result(%rip), %rsi
    movl    $result_len, %edx
    call    print

    movl    %r12d, %eax
    leaq    buf+16(%rip), %rsi
    movl    $10, %ebx

conv:
    xorl    %edx, %edx
    divl    %ebx
    addb    $'0', %dl
    decq    %rsi
    movb    %dl, (%rsi)
    testl   %eax, %eax
    jnz     conv

    leaq    buf+16(%rip), %rdx
    subq    %rsi, %rdx
    call    print

    leaq    nl(%rip), %rsi
    movl    $nl_len, %edx
    call    print

    movl    $60, %eax
    xorl    %edi, %edi
    syscall

print:
    movl    $1, %eax
    movl    $1, %edi
    syscall
    ret

read_num:
    movl    $0, %eax
    movl    $0, %edi
    leaq    buf(%rip), %rsi
    movl    $16, %edx
    syscall

    leaq    buf(%rip), %rsi
    xorl    %eax, %eax

parse:
    movzbl  (%rsi), %ecx
    cmpb    $'\n', %cl
    je      parsed
    subb    $'0', %cl
    imull   $10, %eax
    addl    %ecx, %eax
    incq    %rsi
    jmp     parse

parsed:
    ret
