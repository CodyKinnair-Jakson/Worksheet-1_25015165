all: task1 task1_2 task2

task1.o: task1.asm
	nasm -f elf task1.asm -o task1.o

asm_io.o: asm_io.asm
	nasm -f elf asm_io.asm -o asm_io.o

Driver.o: Driver.c
	gcc -m32 -c Driver.c -o Driver.o

task1: Driver.o task1.o asm_io.o
	gcc -m32 Driver.o task1.o asm_io.o -o task1

task1_2.o: task1_2.asm
	nasm -f elf task1_2.asm -o task1_2.o

task1_2: Driver.o task1_2.o asm_io.o
	gcc -m32 Driver.o task1_2.o asm_io.o -o task1_2

task2.o: task2.asm
	nasm -f elf task2.asm -o task2.o

task2: Driver.o task2.o asm_io.o
	gcc -m32 Driver.o task2.o asm_io.o -o task2

clean:
	rm -rf *.o task1 task1_2 task2