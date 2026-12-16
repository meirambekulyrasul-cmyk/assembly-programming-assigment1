Assignment 1: Numeric Data Inspector (x86-64 NASM)

A. Project Overview
This project implements numeric_inspector.asm in x86-64 NASM assembly syntax using the SASM IDE. The purpose of the Numeric Data Inspector is to demonstrate how integers of different sizes are declared in memory, how data is transferred between memory and processor registers, and how the code performs arithmetic.
Summary of Implemented Functionality
Declares initialized variables db, dw, dd, dq and an assembler constant MULTIPLIER equ 3 in .data.
Reserves uninitialized storage resq in .bss to hold copied values and calculation outputs.
Transfers values from memory into 64-bit general-purpose registers using MOV and MOVZX, then writes them back to separate .bss variables.
Performs unsigned addition, subtraction, multiplication, and division, as well as signed addition -37 + 8 = -29, storing all results in memory for inspection in SASM.

B. Environment and Program Structure
IDE: SASM (SimpleASM)
Assembler: NASM (Netwide Assembler)
Architecture: x86-64 (64-bit mode)
Syntax: NASM

Main NASM Program Sections
1. section .data: stores initialized variables whose values are known at assembly time.
2. section .bss: reserves uninitialized memory space at runtime without increasing the size of the compiled executable on disk.
3. section .text: contains the executable machine instructions executed by the processor.

Program Entry Point
The program declares global main so the linker and SASM runtime environment can locate the entry symbol, and defines main as the starting label where execution begins.

Role of Registers and Memory
CPU Registers (RAX, RBX, ECX/RCX, RDX, R8, R9): high speed storage locations inside the CPU used to hold operands, intermediate results, and dividend or divisor values during arithmetic and data transfer operations.
Memory (.data and .bss): addressable RAM locations used to store persistent program variables and final results. Because x86-64 does not allow direct memory to memory data movement in a single MOV, registers act as intermediaries between memory locations.

C. Data Representation

1. Declared Data Types and Sizes
db is definte byte and its size is 1 byte
dw is define word and its size is 2 bytes
dd is define doubleword and its size is 4 bytes
dq is define quadword and its size is 8 bytes
equ defines a named constant. The assembler computes its value while assembling, and the value cant change afterward.
2. Binary and Hexadecimal Representations
42 (Decimal, byte_value):
Binary: 101010
Hexadecimal: 0x2A
125 (Decimal, first_number):
Binary: 01111101
Hexadecimal: 0x7D
8 (Decimal, second_number):
Binary: 00001000
Hexadecimal: 0x08

3. Signed Integer Representation
Signed integers represent both negative and positive values -2^(n-1) to 2^(n-1) - 1.

4. Little-Endian Representation of qword_value
x86-64 processors store multi-byte values in little-endian order, meaning the least significant byte is placed at the lowest memory address and the most significant byte is placed at the highest memory address.
For qword_value = 0x1122334455667788, the bytes are arranged in memory from lowest address base + 0 to highest address base + 7.

D. Implementation and Results

Data Transfer Instructions
MOVZX (Move with Zero-Extend): used to load byte_value into RAX and word_value into RBX. MOVZX copies the smaller operand into the lower bits of the 64-bit destination register and clears all upper bits to 0, preventing stale data in higher bit positions.
MOV: Used to load dword_value into ECX , load 64-bit quadwords into 64-bit registers, and store register values into .bss memory variables.

Arithmetic Instructions
ADD: adds second_number to first_number in RAX 133.
SUB: subtracts second_number from first_number in RAX.
IMUL: multiplies first_number by second_number in RAX.
DIV: devides first_number by second_number in RAX.
Signed ADD: Loads signed_number into RAX and adds second_number.

Verification Results Table

| Operation \ Variable | Instruction | Expected Result | Hex Representation |

| copy_byte | MOVZX \ MOV | 42 | 0x000000000000002A |

| copy_word | MOVZX \ MOV | 4660 | 0x0000000000001234 |

| copy_dword | MOV | 305419896 | 0x0000000012345678 |

| copy_qword | MOV | 1234605616436508552 | 0x1122334455667788 |

| Addition | ADD | 133 | 0x0000000000000085 |

| Subtraction | SUB | 117 | 0x0000000000000075 |

| Multiplication | IMUL | 1000 | 0x00000000000003E8 |

| Unsigned Division Quotient | DIV | 15 | 0x000000000000000F |

| Unsigned Division Remainder | DIV | 5 | 0x0000000000000005 |

| Signed Addition | ADD | -29 | 0xFFFFFFFFFFFFFFE3 |

E. Instructions to Assemble and Run
1. Launch SASM IDE.
2. Open Settings, Build and verify the configuration:
Mode: x64 (x86-64)
Assembler: NASM
3. Open the source file src/numeric_inspector.asm.
4. Click Build and Run to verify there are zero assembly or link errors.
5. Click Debug and step through the instructions.

F. Reflection
I used the school knowledge to do this work, by remembering the binary, decimal and hexidecimals. Also, assembler is somewaht realted to C++ but is unlike to other programming languages in basis in my opinion. Therefore, High-level languages hide details like data sizes, registers, and temporary storage. In NASM assembly, you have to manage these yourself: match sizes (byte, word, dword, qword), use MOVZX to fill extra bits with zeros when moving smaller values into larger registers, and move data from memory to memory through a register.
To understand RDX RAX and others, i still do not fully understand what is it but i have some acknowledge about it. Like i said high-level hides details about data sizes and registers so u automatically need to write it by yourself in assembler 

Answers to questions:
1. Difference Between Binary, Decimal, and Hexadecimal Number Systems
Binary: Uses two digits 0 and 1. Each digit position represents a power of 2 (2^0, 2^1, 2^2).
Decimal: Uses ten digits 0 through 9. Each position represents a power of 10 (10^0, 10^1, 10^2). It is the standard system for everyday human counting.
Hexadecimal: Uses sixteen symbols 0–9 and A–F, where A=10 through F=15. Each position represents a power of 16 (16^0, 16^1, 16^2). Because 16 = 2^4, one hexadecimal digit maps directly to 4 binary bits.
2. Convert 42 from Decimal to Binary and Hexadecimal
Binary: 101010
32\ (2^5) + 8\ (2^3) + 2\ (2^1) = 42
Hexadecimal: 0x2A
42 \ 16 = 2 with remainder 10 (A), so 2 \times 16 + 10 = 42
3. Bits in a Byte, Word, Doubleword, and Quadword
Byte: 8 bits 
Word: 16 bits 
Doubleword (dword): 32 bits
Quadword (qword): 64 bits
4. Difference Between Signed and Unsigned Integers
Unsigned integers: Represent only non-negative values (0 and positive numbers). For example, 0 to 65536. 
Signed integers: Represent both negative and positive integers (as well as zero). So, it will be the number devided by two. For example, −32768 to 32767.
5. How a Negative Integer Is Represented Using Two's Complement
To find the two's complement representation of a negative number -X in a fixed bit width:
1. Write out the binary representation of the positive +X.
2. Invert all the bits (change every 0 to 1 and every 1 to 0).
3. Add 1 to the inverted binary value.
Why it is useful: The CPU can add and subtract signed two's complement numbers using the same adder hardware as unsigned numbers, and there is only a single representation of zero.
6. Why x86-64 Uses Little-Endian Byte Ordering & qword_value in Memory
Why little-endian: In little-endian ordering, the least significant byte is stored at the lowest memory address, and the most significant byte is stored at the highest address. A major advantage is that reading a multi-byte integer from a single base address works consistently across different operand sizes.
Byte order of qword_value (0x1122334455667788):
Reading from lowest memory address to highest memory address, the 8 bytes appear as:
88 -> 77 -> 66 -> 55 -> 44 -> 33 -> 22 -> 11
7. Difference Between a CPU Register and a Memory Location
CPU Register: A small, high-speed storage location built directly inside the processor core.
Memory Location (RAM): An addressable storage unit in main memory with much larger capacity than registers, but slower to access and addressed via memory addresses.
8. What Happens When a Value Is Loaded into a 64-Bit Register Using MOVZX
MOVZX (Move with Zero-Extend) copies a smaller source operand (such as an 8-bit byte or 16-bit word) into the lower bits of a larger destination register and fills all remaining upper bits with 0. When loading into a 64-bit register, the source value is placed in the low bits and all upper bits up to bit 63 become 0, treating the source as an unsigned value so stale upper bits do not corrupt it.
9. Difference Between MOV and MOVZX
MOV: Copies data between operands (register-to-register, memory-to-register, register-to-memory, or immediate-to-register/memory). For standard MOV with matching operand sizes, bits are copied directly without zero-extending a narrower source to a wider register.
MOVZX: Specifically takes a narrower source operand (like 8-bit or 16-bit) and moves it into a wider destination register while explicitly zero-extending the extra upper bits to 0.
10. Role of the Instruction Pointer and General-Purpose Registers in Program Execution
Instruction Pointer (RIP in x86-64): Holds the memory address of the next instruction to be fetched and executed. After fetching an instruction, the processor advances RIP to point to the next instruction.
General-Purpose Registers (RAX, RBX, RCX, RDX, RSI, RDI, RBP, RSP, R8–R15): Hold temporary data, operands, intermediate calculation results, loop counters, and memory addresses during execution. Some also have conventional or instruction-specific roles for instance, RAX and RDX are used for multiplication and division in IMUL/DIV.
