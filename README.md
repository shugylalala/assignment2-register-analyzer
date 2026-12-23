# Register and Memory Operations Analyzer

## A. Project Overview
[what the program does, 2-3 sentences]

## B. Register Organization
[general-purpose registers; RAX/EAX/AX/AH/AL; why writing EAX clears the upper 32 bits]
[RIP, RFLAGS, RSP, RBP, CS, DS, SS, ES: one line each; which are general-purpose and which are special]
[how RIP changed; what you saw in RSP and RFLAGS]

## C. Addressing Modes
[register, immediate, direct, register indirect, based-indexed, displacement]
[source and destination in the mov instructions]
[address = base + index*scale + displacement; why scale is 8]

## D. Processor Flags
| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

[meaning of each flag; signed overflow vs unsigned carry]

## E. Bitwise Operations
| Operation | A | B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 (0x0C) |
| OR | 00111100 | 00001111 | 00111111 (0x3F) |
| XOR | 00111100 | 00001111 | 00110011 (0x33) |
| NOT | 00111100 | - | 11000011 (0xC3) |

[how each works; why NOT does not change flags]

## F. How to Run
Ubuntu (UTM virtual machine), SASM, NASM, x64 mode.
Open src/register_analyzer.asm in SASM, then Build, Run or Debug.

## G. Reflection
[1-2 paragraphs: registers, addressing, flags, bitwise uses, your difficulties]
