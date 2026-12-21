.global sum

sum:
	pushl %ebp
	movl	%esp, %ebp
	movl	8(%ebp), %eax
	addl	12(%ebp), %eax
	leave
	ret
