build-hello:
	as --32 ./src_hello/main.s -o ./src_hello/hello.o
	ld -m elf_i386 ./src_hello/hello.o -o ./build/hello
run-hello: build-hello
	./build/hello
