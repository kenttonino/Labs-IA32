# as | GNU Assembler
# --32 | Intel i386 (32-bit)
ASSEMBLER = as --32
# ld | GNU Linker
# -m elf_i386 | Target emulation to produce a 32-bit ELF executable.
LINKER = ld -m elf_i386

build-hello:
	${ASSEMBLER} ./src_hello/main.s -o ./src_hello/main.o
	${LINKER} ./src_hello/main.o -o ./build/hello
run-hello: build-hello
	./build/hello
