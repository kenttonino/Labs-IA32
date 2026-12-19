.global _start
.text
_start:
	movl $4, %eax
	movl $1, %ebx
	movl $message, %ecx
	movl $length, %edx
	int $0x80

	movl $1, %eax
	movl $0, %ebx
	int $0x80

.data
message:
	.asciz "Hello, World! \n"
	length = . - message
