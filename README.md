Member: Gutierrez, Hanz Gabriel A.

Running the Code:
1. Open the directory of your code
2. Type to assemble the code: nasm -fwin64 acceleration.asm -o acceleration.obj
3. Type to compile your code: gcc -m64 -c main.c -o main.o
4. Type to link the codes: gcc main.o acceleration.obj -o program.exe -Wl,-subsystem,console
5. Type to run the file: ./program.exe
