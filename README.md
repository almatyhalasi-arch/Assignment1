# Assignment1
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
