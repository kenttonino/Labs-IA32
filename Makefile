# as | GNU Assembler
# --32 | Intel i386 (32-bit)
ASSEMBLER = as --32
# ld | GNU Linker
# -m elf_i386 | Target emulation to produce a 32-bit ELF executable.
LINKER = ld -m elf_i386

# --------------------------------- #
# 																  #
# Scripts for hello source program. #
# 																  #
# --------------------------------- #
build-hello:
	${ASSEMBLER} ./src_hello/main.s -o ./src_hello/main.o
	${LINKER} ./src_hello/main.o -o ./build/hello
run-hello: build-hello
	./build/hello

# -------------------------------- #
# 																 #
# Scripts for loop source program. #
#                                  #
# -------------------------------- #
build-loop:
	${ASSEMBLER} ./src_loop/main.s -o ./src_loop/main.o
	${LINKER} ./src_loop/main.o -o ./build/loop
run-loop: build-loop
	./build/loop

# ------------------------------- #
# 																#
# Scripts for sum source program. #
# 																#
# ------------------------------- #
build-sum:
	${ASSEMBLER} ./src_sum/sum/sum.s -o ./src_sum/sum/sum.o
	${ASSEMBLER} ./src_sum/main.s -o ./src_sum/main.o
	${LINKER} ./src_sum/sum/sum.o ./src_sum/main.o -o ./build/sum
run-sum:
	./build/sum
