# Assignment 1: Numeric Data Inspector

## A. Project Overview
This project is a small x86-64 NASM assembly program (`src/numeric_inspector.asm`) created in SASM. The purpose of the Numeric Data Inspector is to show how different integer sizes (`byte`, `word`, `dword`, `qword`) are declared in memory, loaded into 64-bit CPU registers, saved back into `.bss` memory, and used in basic arithmetic operations (`ADD`, `SUB`, `IMUL`, `DIV`) as well as signed addition.

## B. Environment and Program Structure
- **IDE:** SASM
- **Assembler:** NASM (Intel syntax)
- **Architecture:** x86-64 (`x64` mode)

The program is divided into three main sections:
- `section .data`: Stores initialized variables (`byte_value`, `word_value`, `dword_value`, `qword_value`, `first_number`, `second_number`, `signed_number`) and the constant `MULTIPLIER equ 3`.
- `section .bss`: Reserves uninitialized memory (`resq 1`) to store the transferred values and arithmetic results.
- `section .text`: Contains the executable instructions. The entry point is defined with `global main` and `main:`.

In assembly, **memory** stores variables persistently, while **registers** (`RAX`, `RDX`, etc.) act as fast temporary storage inside the CPU where values must be loaded before calculations can be performed.

## C. Data Representation

### Declared Variables and Sizes
| Variable / Constant | Directive | Size (Bytes) | Initial Value |
|---|---|---|---|
| `byte_value` | `db` | 1 | `0x2A` (42) |
| `word_value` | `dw` | 2 | `0x1234` |
| `dword_value` | `dd` | 4 | `0x12345678` |
| `qword_value` | `dq` | 8 | `0x1122334455667788` |
| `first_number` | `dq` | 8 | `125` |
| `second_number` | `dq` | 8 | `8` |
| `signed_number` | `dq` | 8 | `-37` |
| `MULTIPLIER` | `equ` | 0 (constant) | `3` |

### Data Representation Analysis

1. **What is the difference between binary, decimal, and hexadecimal number systems?**
   - **Decimal (base 10)** uses digits `0-9` and is the normal system people use.
   - **Binary (base 2)** uses only `0` and `1`, which is how computers store and process data in hardware.
   - **Hexadecimal (base 16)** uses `0-9` and `A-F`. It is a shorter way to write binary numbers because 1 hex digit equals 4 bits (and 2 hex digits equal 1 byte).

2. **Convert `42` from decimal to binary and hexadecimal.**
   - `42 = 32 + 8 + 2`
   - **Binary:** `00101010` (or `101010`)
   - **Hexadecimal:** `0x2A` (`0010` = `2`, `1010` = `10` = `A`)

3. **How many bits are contained in a byte, word, doubleword, and quadword?**
   - **Byte (`db`)**: 1 byte = 8 bits
   - **Word (`dw`)**: 2 bytes = 16 bits
   - **Doubleword (`dd`)**: 4 bytes = 32 bits
   - **Quadword (`dq`)**: 8 bytes = 64 bits

   In NASM, `db`, `dw`, `dd`, and `dq` are used in `.data` to declare initialized variables of 1, 2, 4, and 8 bytes. A **variable** takes up memory space and can change while the program runs, while a **constant** (like `MULTIPLIER equ 3`) does not use memory and is just replaced with its value during assembly.

4. **What is the difference between signed and unsigned integers?**
   - **Unsigned integers** can only be 0 or positive numbers, and all bits are used for the value (for example, 8-bit is `0` to `255`).
   - **Signed integers** can be negative or positive. The highest bit is used for the sign (`0` for positive, `1` for negative), so 8-bit is `-128` to `127`.

5. **How is a negative integer represented using two's complement?**
   To get the two's complement of a negative number, you take the binary of the positive number, flip all the bits (`0` to `1` and `1` to `0`), and then add `1`.
   - For example, `+37` in 8-bit binary is `00100101`. Flipping the bits gives `11011010`, and adding `1` gives `11011011` (`0xDB`). In 64-bit, `-37` is `0xFFFFFFFFFFFFFFDB`.
   - Using the same method, `-29` in 64-bit is `0xFFFFFFFFFFFFFFE3`.

6. **Why does x86-64 use little-endian byte ordering?**
   In little-endian, the lowest byte (least significant byte) is stored at the lowest memory address. x86-64 uses it because the CPU can read a value as 1, 2, 4, or 8 bytes starting from the exact same memory address, and it also keeps compatibility with older x86 processors.

   For `qword_value = 0x1122334455667788`, the bytes in memory from lowest address to highest address are stored in reverse byte order:
   `88 77 66 55 44 33 22 11`

7. **Explain the difference between a CPU register and a memory location.**
   - A **CPU register** (like `RAX` or `RDX`) is inside the CPU. It is very fast, but there are only a few registers and each holds 64 bits.
   - A **memory location** (like `[first_number]`) is in RAM. It is slower than registers, but it has much more space and stores variables from `.data` and `.bss`.

8. **What happens when a value is loaded into a 64-bit register using `MOVZX`?**
   `MOVZX` loads a smaller unsigned value (1 byte or 2 bytes) into the lower bits of a 64-bit register and sets all the remaining upper bits to `0`. For example, `movzx rax, byte [byte_value]` puts `0x2A` into `AL` and fills the rest of `RAX` with zeros (`0x000000000000002A`).

9. **What is the difference between `MOV` and `MOVZX`?**
   - `MOV` copies data between operands of the same size (for example, 64-bit to 64-bit). If you use `MOV` with an 8-bit or 16-bit register, the upper bits of the 64-bit register stay unchanged (for 32-bit registers like `EAX`, x86-64 automatically clears the upper 32 bits).
   - `MOVZX` copies a smaller operand (8-bit or 16-bit) into a larger register and fills all the extra upper bits with `0`.

10. **What is the role of the instruction pointer and general-purpose registers in program execution?**
    - The **instruction pointer (`RIP`)** holds the address of the next instruction the CPU will execute, so it controls the order of the program.
    - **General-purpose registers** (`RAX`, `RBX`, `RCX`, `RDX`, etc.) are used to hold data, addresses, and temporary results during calculations (for example, `DIV` uses `RAX` for the quotient and `RDX` for the remainder).

## D. Implementation and Results

### Instructions Used
- **Data Transfer:** `MOV` (for 64-bit transfers and 32-bit `EAX` loads) and `MOVZX` (for zero-extending 8-bit and 16-bit values into 64-bit `RAX`).
- **Arithmetic:** `ADD`, `SUB`, `IMUL`, `DIV`, and `XOR` (used to clear `RDX` before unsigned `DIV`).

### Expected vs. Actual Results
| Operation | Instruction | Expected Result | Actual Result |
|---|---|---|---|
| Addition (`125 + 8`) | `ADD` | `133` | `133` |
| Subtraction (`125 - 8`) | `SUB` | `117` | `117` |
| Multiplication (`125 * 8`) | `IMUL` | `1000` | `1000` |
| Unsigned Division (`125 / 8`) | `DIV` | Quotient: `15`, Remainder: `5` | Quotient: `15`, Remainder: `5` |
| Signed Addition (`-37 + 8`) | `ADD` | `-29` (`0xFFFFFFFFFFFFFFE3`) | `-29` (`0xFFFFFFFFFFFFFFE3`) |

### Verification Screenshots
![Memory Results in SASM](docs/screenshots/memory_results.png)

![Registers in SASM](docs/screenshots/registers.png)

## E. Instructions to Assemble and Run
1. Open **SASM** and go to **Settings -> Build**.
2. Select **Mode:** `x64` and **Assembler:** `NASM`.
3. Open `src/numeric_inspector.asm`.
4. Click **Build** (`Ctrl + F9`) to assemble and link the program.
5. Click **Debug** (`F5`), place a breakpoint on `xor eax, eax`, and open **Debug -> Show registers** and **Debug -> Show memory** to inspect the register and memory values.

## F. Reflection
In this assignment, I learned the basic layout of an x86-64 NASM program (`.data`, `.bss`, and `.text`) and how data moves between memory and CPU registers. In high-level languages, adding or dividing numbers takes one simple line, whereas in assembly I had to load values into registers first, match the right operand sizes (`byte`, `word`, `dword`, `qword`), and clear `RDX` with `xor rdx, rdx` before running `DIV`.

The hardest part for me at first was figuring out how to inspect `.bss` variables in the SASM debugger and understanding why `MOVZX` is required for 8-bit and 16-bit values. Once I set the breakpoint at the end of `main` and watched the memory values update, seeing results like `133`, `15`, `5`, and `-29` made the concepts much easier to understand.
