Assignment 1: Numeric Data Inspector (x86-64 NASM)

A. Project Overview
This project implements numeric_inspector.asm in x86-64 NASM assembly syntax using the SASM IDE. The purpose of the Numeric Data Inspector is to demonstrate how integers of different sizes are declared in memory, how data is transferred between memory and processor registers, and how the CPU performs unsigned and signed integer arithmetic.

Summary of Implemented Functionality
- Declares initialized variables (db, dw, dd, dq) and an assembler constant (MULTIPLIER equ 3) in .data.
- Reserves uninitialized storage (resq) in .bss to hold copied values and calculation outputs.
- Transfers values from memory into 64-bit general-purpose registers using MOV and MOVZX, then writes them back to separate .bss variables.
- Performs unsigned addition (ADD), subtraction (SUB), multiplication (IMUL), and division (DIV), as well as signed addition (-37 + 8 = -29), storing all results in memory for inspection in SASM.


B. Environment and Program Structure
- IDE: SASM (SimpleASM)
- Assembler: NASM (Netwide Assembler)
- Architecture: x86-64 (64-bit mode)
- Syntax: NASM (Intel syntax)

Main NASM Program Sections
1. section .data: Stores initialized variables whose values are known at assembly time, along with assembler constants defined via equ.
2. section .bss: Reserves uninitialized memory space at runtime (using directives such as resq) without increasing the size of the compiled executable on disk.
3. section .text: Contains the executable machine instructions executed by the processor.

Program Entry Point
- The program declares global main so the linker and SASM runtime environment can locate the entry symbol, and defines main: as the starting label where execution begins.

Role of Registers and Memory
- CPU Registers (RAX, RBX, ECX/RCX, RDX, R8, R9): High-speed storage locations inside the CPU used to hold operands, intermediate results, and dividend/divisor values during arithmetic and data transfer operations.
- Memory (.data and .bss): Addressable RAM locations used to store persistent program variables and final results. Because x86-64 does not allow direct memory-to-memory data movement in a single MOV, registers act as intermediaries between memory locations.

---

C. Data Representation

1. Declared Data Types and Sizes
| Variable / Constant | Directive | Size (Bytes) | Size (Bits) | Initial Value | Description |
| byte_value | db | 1 byte | 8 bits | 0x2A (42_{10}) | Unsigned/raw 8-bit integer |
| word_value | dw | 2 bytes | 16 bits | 0x1234 (4660_{10}) | 16-bit integer |
| dword_value | dd | 4 bytes | 32 bits | 0x12345678 (305419896_{10}) | 32-bit integer |
| qword_value | dq | 8 bytes | 64 bits | 0x1122334455667788 | 64-bit integer |
| first_number | dq | 8 bytes | 64 bits | 125 | First arithmetic operand |
| second_number | dq | 8 bytes | 64 bits | 8 | Second arithmetic operand |
| signed_number | dq | 8 bytes | 64 bits | -37 | Signed 64-bit integer |
| MULTIPLIER | equ | 0 bytes | — | 3 | Assembly-time constant (no RAM allocated) |

- Difference between db, dw, dd, and dq: Each directive allocates a different unit size in .data: db (define byte, 1 byte), dw (define word, 2 bytes), dd (define doubleword, 4 bytes), and dq (define quadword, 8 bytes).
- Variable vs. Constant in NASM: A variable (db, dw, dd, dq) occupies memory at a specific address and can be read or modified at runtime. A constant (equ) is substituted directly as an immediate literal by the assembler before execution and occupies no memory.

2. Binary and Hexadecimal Representations
- 42 (Decimal / byte_value):
  - Binary: 101010 (00101010 in 8 bits, since 32 + 8 + 2 = 42)
  - Hexadecimal: 0x2A (2 \ 16 + 10 = 42)
- 125 (Decimal / first_number):
  - Binary: 01111101
  - Hexadecimal: 0x7D
- 8 (Decimal / second_number):
  - Binary: 00001000
  - Hexadecimal: 0x08

3. Signed Integer Representation (Two's Complement)
- Signed vs. Unsigned: Unsigned integers represent only non-negative values (0 to 2^n - 1). Signed integers represent both negative and positive values (-2^{n-1} to 2^{n-1} - 1), using the most significant bit (MSB) as the sign indicator (0 for non-negative, 1 for negative).
- Two's Complement Conversion: To represent a negative number -X, invert all bits of +X (one's complement) and add 1. This allows the CPU to perform signed and unsigned addition/subtraction with the same adder circuitry.
- Example (signed_number = -37 and -37 + 8 = -29):
  - +37_{10} in 64-bit hex: 0x0000000000000025
  - -37_{10} in 64-bit two's complement hex: 0xFFFFFFFFFFFFFFDB
  - -29_{10} in 64-bit two's complement hex: 0xFFFFFFFFFFFFFFE3

4. Little-Endian Representation of qword_value
x86-64 processors store multi-byte values in little-endian order, meaning the least significant byte (LSB) is placed at the lowest memory address and the most significant byte (MSB) is placed at the highest memory address. This allows smaller-width reads from the same base address without recalculating memory offsets.

For qword_value = 0x1122334455667788, the bytes are arranged in memory from lowest address (base + 0) to highest address (base + 7) as follows:

| Memory Offset | base + 0 | base + 1 | base + 2 | base + 3 | base + 4 | base + 5 | base + 6 | base + 7 |
| Byte Value (Hex) | 0x88 | 0x77 | 0x66 | 0x55 | 0x44 | 0x33 | 0x22 | 0x11 |


D. Implementation and Results

Data Transfer Instructions
- MOVZX (Move with Zero-Extend): Used to load byte_value (8-bit) into RAX and word_value (16-bit) into RBX. MOVZX copies the smaller operand into the lower bits of the 64-bit destination register and clears all upper bits to 0, preventing stale data in higher bit positions.
- MOV: Used to load dword_value into ECX (which automatically zero-extends the upper 32 bits of RCX in x86-64), load 64-bit quadwords (qword_value, first_number, second_number) into 64-bit registers, and store register values into .bss memory variables.

Arithmetic Instructions
- ADD: Adds second_number (8) to first_number (125) in RAX 133 (res_add).
- SUB: Subtracts second_number (8) from first_number (125) in RAX 117 (res_sub).
- IMUL: Multiplies first_number (125) by second_number (8) in RAX 1000 (res_imul).
- DIV: Performs unsigned 64-bit division of RDX:RAX by RCX (8). RDX is cleared with xor rdx, rdx beforehand so RDX:RAX holds 125. After div rcx, RAX holds the quotient (15) and RDX holds the remainder (5).
- Signed ADD: Loads signed_number (-37) into RAX and adds second_number (8) -29 (res_signed).

Verification Results Table
| Operation / Variable | Instruction | Expected Result | Actual Result (SASM) | Hex Representation |
| copy_byte | MOVZX / MOV | 42 | 42 | 0x000000000000002A |
| copy_word | MOVZX / MOV | 4660 | 4660 | 0x0000000000001234 |
| copy_dword | MOV | 305419896 | 305419896 | 0x0000000012345678 |
| copy_qword | MOV | 1234605616436508552 | 1234605616436508552 | 0x1122334455667788 |
| Addition (res_add) | ADD | 133 | 133 | 0x0000000000000085 |
| Subtraction (res_sub) | SUB | 117 | 117 | 0x0000000000000075 |
| Multiplication (res_imul) | IMUL | 1000 | 1000 | 0x00000000000003E8 |
| Unsigned Division Quotient (res_div_quot) | DIV | 15 | 15 | 0x000000000000000F |
| Unsigned Division Remainder (res_div_rem) | DIV | 5 | 5 | 0x0000000000000005 |
| Signed Addition (res_signed) | ADD | -29 | -29 | 0xFFFFFFFFFFFFFFE3 |


E. Instructions to Assemble and Run
1. Launch SASM IDE.
2. Open Settings Build and verify the configuration:
   - Mode: x64 (x86-64 architecture)
   - Assembler: NASM
3. Open the source file src/numeric_inspector.asm.
4. Click Build and Run (F9) to verify there are zero assembly or linker errors.
5. Click Debug (F8) and step through the instructions (F7) while monitoring the Registers panel and Memory / Watch window to inspect the .bss variables (copy_byte through res_signed).


F. Reflection
I used the school knowledge to do this work, by remembering the binary, decimal and hexidecimals. Also, assembler is somewaht realted to C++ but is unlike to other programming languages in basis in my opinion. Therefore, High-level languages hide details like data sizes, registers, and temporary storage. In NASM assembly, you have to manage these yourself: match sizes (byte, word, dword, qword), use MOVZX to fill extra bits with zeros when moving smaller values into larger registers, and move data from memory to memory through a register.
To understand RDX RAX and others, i still do not fully understand what is it but i have some acknowledge about it. Like i said high-level hides details about data sizes and registers so u automatically need to write it by yourself in assembler 


Answers to questions:
1. Difference Between Binary, Decimal, and Hexadecimal Number Systems
- Binary (Base-2): Uses two digits (0 and 1). Each digit position represents a power of 2 (2^0, 2^1, 2^2). Digital circuits and CPUs naturally operate in binary because hardware states are typically on/off or high/low voltage.
- Decimal (Base-10): Uses ten digits (0 through 9). Each position represents a power of 10 (10^0, 10^1, 10^2). It is the standard system for everyday human counting.
- Hexadecimal (Base-16): Uses sixteen symbols (0–9 and A–F, where A=10 through F=15). Each position represents a power of 16 (16^0, 16^1, 16^2). Because 16 = 2^4, one hexadecimal digit maps directly to 4 binary bits, making hex a compact, readable shorthand for binary data and memory addresses.
2. Convert 42 from Decimal to Binary and Hexadecimal
- Binary: 101010 (or 00101010 as an 8-bit byte)
  - 32\ (2^5) + 8\ (2^3) + 2\ (2^1) = 42
- Hexadecimal: 0x2A (or 2Ah)
  - 42 \ 16 = 2 with remainder 10 (A), so 2 \times 16 + 10 = 42
3. Bits in a Byte, Word, Doubleword, and Quadword
- Byte: 8 bits (1 byte)
- Word: 16 bits (2 bytes)
- Doubleword (dword): 32 bits (4 bytes)
- Quadword (qword): 64 bits (8 bytes)
4. Difference Between Signed and Unsigned Integers
- Unsigned integers: Represent only non-negative values (0 and positive numbers). All bits contribute to the magnitude; for an n-bit unsigned value, the range is 0 to 2^n - 1.
- Signed integers: Represent both negative and positive integers (as well as zero). In standard x86-64 two's complement representation, the most significant bit (MSB) acts as the sign bit (0 for non-negative, 1 for negative), giving a range of -2^{n-1} to 2^{n-1} - 1.
5. How a Negative Integer Is Represented Using Two's Complement
To find the two's complement representation of a negative number -X in a fixed bit width:
1. Write out the binary representation of the positive magnitude +X.
2. Invert all the bits (change every 0 to 1 and every 1 to 0) — this gives the one's complement.
3. Add 1 to the inverted binary value (ignoring overflow beyond the bit width).
Why it is useful: The CPU can add and subtract signed two's complement numbers using the same adder hardware as unsigned numbers, and there is only a single representation of zero.
6. Why x86-64 Uses Little-Endian Byte Ordering & qword_value in Memory
Why little-endian: In little-endian ordering, the least significant byte (LSB) is stored at the lowest memory address, and the most significant byte (MSB) is stored at the highest address. A major advantage is that reading a multi-byte integer from a single base address works consistently across different operand sizes (for example, reading the low byte or low dword of a value starts at the exact same address).
Byte order of qword_value (0x1122334455667788):
Reading from lowest memory address to highest memory address, the 8 bytes appear as:
88 -> 77 -> 66 -> 55 -> 44 -> 33 -> 22 -> 11
7. Difference Between a CPU Register and a Memory Location
- CPU Register: A small, high-speed storage location built directly inside the processor core. Access takes virtually no extra memory bus delay, and arithmetic/logic instructions operate directly on registers, though there are only a limited number of them.
- Memory Location (RAM): An addressable storage unit in main memory with much larger capacity than registers, but slower to access and addressed via memory addresses (often through cache hierarchies). Instructions frequently load data from memory into registers to process it and store results back to memory.
8. What Happens When a Value Is Loaded into a 64-Bit Register Using MOVZX
MOVZX (Move with Zero-Extend) copies a smaller source operand (such as an 8-bit byte or 16-bit word) into the lower bits of a larger destination register and fills all remaining upper bits with 0. When loading into a 64-bit register, the source value is placed in the low bits and all upper bits up to bit 63 become 0, treating the
source as an unsigned value so stale upper bits do not corrupt it.
9. Difference Between MOV and MOVZX
- MOV: Copies data between operands (register-to-register, memory-to-register, register-to-memory, or immediate-to-register/memory). For standard MOV with matching operand sizes, bits are copied directly without zero-extending a narrower source to a wider register (note: in 64-bit mode, writing to a 32-bit register like EAX automatically zero-extends the upper 32 bits of RAX, whereas 8-bit or 16-bit register writes do not zero the upper bits).
- MOVZX: Specifically takes a narrower source operand (like 8-bit or 16-bit) and moves it into a wider destination register while explicitly zero-extending the extra upper bits to 0.
10. Role of the Instruction Pointer and General-Purpose Registers in Program Execution
- Instruction Pointer (RIP in x86-64): Holds the memory address of the next instruction to be fetched and executed. After fetching an instruction, the processor advances RIP to point to the next instruction (or sets it to a target address during jumps, calls, and returns).
- General-Purpose Registers (RAX, RBX, RCX, RDX, RSI, RDI, RBP, RSP, R8–R15): Hold temporary data, operands, intermediate calculation results, loop counters, and memory addresses during execution. Some also have conventional or instruction-specific roles (for instance, RAX and RDX are used for multiplication and division in IMUL/DIV, and RSP tracks the stack pointer).
