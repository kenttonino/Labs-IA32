build-hello:
	# as | GNU Assembler
	# --32 | Intel i386 (32-bit)
	as --32 ./src_hello/main.s -o ./src_hello/main.o
	# ld | GNU Linker
	# -m elf_i386 | Target emulation to produce a 32-bit ELF executable.
	ld -m elf_i386 ./src_hello/main.o -o ./build/hello
run-hello: build-hello
	./build/hello
