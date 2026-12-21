.extern sum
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
		# ----------------- #
		#										#
    # Read and parse a. #
		#										#
		# ----------------- #
    movl    $4, %eax
    movl    $1, %ebx
    movl    $promp_a, %ecx
    movl    $promp_a_len, %edx
    int     $0x80

    movl    $3, %eax
    movl    $0, %ebx
    movl    $buf, %ecx
    movl    $16, %edx
    int     $0x80

    movl    $buf, %esi
    xorl    %ecx, %ecx
pa:
    movzbl  (%esi), %eax
    cmpb    $'\n', %al
    je      pa_done
    subb    $'0', %al
    imull   $10, %ecx
    addl    %eax, %ecx
    incl    %esi
    jmp     pa

pa_done:
    movl    %ecx, %edi

		# ----------------- #
		#										#
    # Read and parse b. #
		#										#
		# ----------------- #
    movl    $4, %eax
    movl    $1, %ebx
    movl    $promp_b, %ecx
    movl    $promp_b_len, %edx
    int     $0x80

    movl    $3, %eax
    movl    $0, %ebx
    movl    $buf, %ecx
    movl    $16, %edx
    int     $0x80

    movl    $buf, %esi
    xorl    %ecx, %ecx
pb:
    movzbl  (%esi), %eax
    cmpb    $'\n', %al
    je      pb_done
    subb    $'0', %al
    imull   $10, %ecx
    addl    %eax, %ecx
    incl    %esi
    jmp     pb

pb_done:
		# -------------- #
		#								 #
    # call sum(a, b) #
		#								 #
		# -------------- #
    pushl   %ecx
    pushl   %edi
    call    sum
    addl    $8, %esp
    movl    %eax, %edi

		# ------------- #
		#								#
    # print "Sum: " #
		#								#
		# ------------- #
    movl    $4, %eax
    movl    $1, %ebx
    movl    $result, %ecx
    movl    $result_len, %edx
    int     $0x80

		# ------------------------- #
		#														#
    # print result as a number. #
		#														#
		# ------------------------- #
    movl    %edi, %eax
    movl    $buf+16, %esi
    movl    $10, %ebx
conv:
    xorl    %edx, %edx
    divl    %ebx
    addb    $'0', %dl
    decl    %esi
    movb    %dl, (%esi)
    testl   %eax, %eax
    jnz     conv

    movl    $buf+16, %edx
    subl    %esi, %edx
    movl    %esi, %ecx
    movl    $4, %eax
    movl    $1, %ebx
    int     $0x80

    movl    $4, %eax
    movl    $1, %ebx
    movl    $nl, %ecx
    movl    $nl_len, %edx
    int     $0x80

    movl    $1, %eax
    xorl    %ebx, %ebx
    int     $0x80
