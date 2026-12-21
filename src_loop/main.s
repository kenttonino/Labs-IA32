# Make _start visible to the linker.
.global _start

# Code section and program entry point.
.text
_start:
	# i = 0
	movl $0, %esi

# Top of the loop.
loop:
	# Compare i with 5.
	cmpl $5, %esi
	# If i > 5, leave the loop.
	jg done

	# Copy i into eax.
	movl %esi, %eax
	# Convert the digit to ASCII.
	addb $'0', %al
	# Store it as the first byte of buf.
	movb %al, buf

	# System call number 4: write.
	movl $4, %eax
	# File descriptor 1: stdout.
	movl $1, %ebx
	# Address of the bytes to write.
	movl $buf, %ecx
	# Write 2 bytes: digit and newline.
	movl $2, %edx
	# Call the kernel.
	int $0x80

	# i++
	incl %esi
	# Repeat
	jmp loop

# Loop exit.
done:
	# System call number 1: exit.
	movl $1, %eax
	# Write status 0.
	xorl %ebx, %ebx
	# Call the kernel.
	int $0x80

# Initialize data section.
.data
# Digit placeholder and newline.
buf: .ascii "0\n"
