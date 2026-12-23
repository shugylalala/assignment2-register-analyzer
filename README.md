# Register and Memory Operations Analyzer

## A. Project Overview
This project is a NASM x86-64 program that analyzes register and memory operations. It demonstrates register sizes, addressing modes, processor flags (ZF, CF, SF, OF) and bitwise operations (AND, OR, XOR, NOT). The results were checked with the SASM debugger.

## B. Register Organization
General-purpose registers (RAX, RBX, RCX, RDX and others) hold data, addresses and results of calculations. Smaller names refer to parts of the same register: EAX is the lower 32 bits of RAX, AX is the lower 16 bits, AL is bits 0–7 and AH is bits 8–15. Writing to AL, AH or AX keeps the other bits. Writing to EAX clears the upper 32 bits of RAX because x86-64 zero-extends 32-bit results. This also avoids a dependency on the old value.

Special-purpose registers:
- **RIP** holds the address of the next instruction.
- **RFLAGS** stores status and control flags.
- **RSP** points to the top of the stack.
- **RBP** is usually the base of the current stack frame (it can also be used as a general register).
- **CS** is the code segment.
- **DS** is the data segment.
- **SS** is the stack segment.
- **ES** is an extra data segment.

In the debugger, RIP increased after each instruction by the length of that instruction. RSP changes only when the stack is used (push, pop, call, ret). RFLAGS changed after arithmetic and logical instructions, but not after MOV.

![registers 1](docs/screenshots/Screenshot%202026-12-23%20at%2021.32.11.png)
![registers 2](docs/screenshots/Screenshot%202026-12-23%20at%2021.32.21.png)
![registers 3](docs/screenshots/Screenshot%202026-12-23%20at%2021.32.38.png)
![RIP RSP RFLAGS](docs/screenshots/Screenshot%202026-12-23%20at%2021.34.34.png)

## C. Addressing Modes
- **Register:** the operand is in a register (`mov rax, rbx`). RBX is the source, RAX is the destination.
- **Immediate:** the constant is part of the instruction (`mov rcx, 100`, `mov rdx, 0x1234`). The constant is the source, RCX or RDX is the destination.
- **Direct:** the memory label gives the address (`[numbers]`).
- **Register indirect:** a register holds the address (`[rbx]`, loaded with LEA).
- **Based-indexed:** base plus scaled index (`[rbx + rcx*8]`).
- **Displacement:** a constant offset is added (`[rbx + 8]` is the second element).

The effective address is base + index × scale + displacement. The scale is 8 because each 64-bit integer takes 8 bytes.

![register and immediate](docs/screenshots/Screenshot%202026-12-23%20at%2021.35.42.png)
![register indirect](docs/screenshots/Screenshot%202026-12-23%20at%2021.37.26.png)
![memory 1](docs/screenshots/Screenshot%202026-12-23%20at%2021.38.04.png)
![memory 2](docs/screenshots/Screenshot%202026-12-23%20at%2021.38.14.png)
![memory 3](docs/screenshots/Screenshot%202026-12-23%20at%2021.38.25.png)
![fifth element](docs/screenshots/Screenshot%202026-12-23%20at%2021.38.44.png)
![memory check](docs/screenshots/Screenshot%202026-12-23%20at%2021.44.49.png)
![memory addressing results](docs/screenshots/Screenshot%202026-12-23%20at%2021.49.35.png)

## D. Processor Flags
| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

- **ZF (Zero Flag)** is set when the result is zero. In 25 - 25 the result is 0, so ZF = 1.
- **CF (Carry Flag)** shows an unsigned carry or borrow. In 3 - 5, 3 is smaller than 5, so a borrow is needed and CF = 1.
- **SF (Sign Flag)** copies the most significant bit of the result. 0xFFFE and 0x80 both have this bit set, so SF = 1.
- **OF (Overflow Flag)** shows that a signed result does not fit in the operand size. The signed 8-bit range is -128 to 127, so 127 + 1 gives 0x80, which is read as -128, and OF = 1.

Unsigned carry (CF) and signed overflow (OF) are different checks. In 127 + 1, the unsigned result 128 fits in 8 bits (CF = 0), but it does not fit in the signed range (OF = 1). In 3 - 5, the unsigned subtraction needs a borrow (CF = 1), but the signed result -2 is valid (OF = 0).

![ZF](docs/screenshots/Screenshot%202026-12-23%20at%2021.40.16.png)
![CF SF](docs/screenshots/Screenshot%202026-12-23%20at%2021.40.51.png)
![OF](docs/screenshots/Screenshot%202026-12-23%20at%2021.41.05.png)

## E. Bitwise Operations
| Operation | A | B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 (0x0C) |
| OR | 00111100 | 00001111 | 00111111 (0x3F) |
| XOR | 00111100 | 00001111 | 00110011 (0x33) |
| NOT | 00111100 | - | 11000011 (0xC3) |

- **AND** sets a bit only if it is 1 in both operands. Bits 2 and 3 remain set (0x0C).
- **OR** sets a bit if it is 1 in at least one operand. Bits 0–5 are set (0x3F).
- **XOR** sets a bit only if the operand bits are different. Bits 0, 1, 4 and 5 differ (0x33).
- **NOT** inverts every bit of a single operand (0x3C becomes 0xC3).

does not change any flags because the x86 architecture defines it this way. AND, OR and XOR do update flags: they clear CF and OF and set ZF and SF according to the result.

![AND](docs/screenshots/Screenshot%202026-12-23%20at%2021.41.21.png)
![OR](docs/screenshots/Screenshot%202026-12-23%20at%2021.41.28.png)
![XOR](docs/screenshots/Screenshot%202026-12-23%20at%2021.41.37.png)
![NOT](docs/screenshots/Screenshot%202026-12-23%20at%2021.42.13.png)

## F. How to Run
Ubuntu (UTM virtual machine), SASM, NASM, x64 mode.
Open src/register_analyzer.asm in SASM, then Build, Run or Debug.

## G. Reflection
In this assignment I learned how RAX, EAX, AX, AH and AL are parts of the same register. Writing to AL or AX keeps the other bits, but writing to EAX clears the upper 32 bits of RAX. Addressing modes showed me different ways to reach data in memory, and for 64-bit array elements the index must be multiplied by 8.

Flags are important because the processor uses them for comparisons and conditional jumps. Bitwise operations are used for masking, setting, toggling and inverting bits, for example in permissions or hardware control. The most difficult part for me was using the SASM debugger and checking the flags right after each instruction.
