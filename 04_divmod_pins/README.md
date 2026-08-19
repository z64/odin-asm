# Lesson 04: Quotient, Remainder, and Pins

Implement a helper that divides a byte count by a page size and returns both the
number of complete pages and leftover bytes.

## Task

Add all required ties and pins, clear the high half of the dividend, and perform
the division. Afterward, explain why each binding is necessary.

AMD64's one-operand unsigned `div` has fixed, implicit locations:

```text
input dividend:  %rdx:%rax (a 128-bit value)
explicit divisor: the operand written after div
output quotient: %rax
output remainder: %rdx
```

`bytes -> pages = %rax` both ties and pins: `%rax` starts with `bytes` and ends
with `pages`. `leftover = %rdx` pins the second result. Clearing `%rdx` makes the
high half of the unsigned dividend zero.

## Instruction Reference

```text
xor destination, source
    Bitwise exclusive-or. xor a register with itself to produce zero.

div divisor
    Unsigned divide %rdx:%rax by divisor; quotient goes to %rax and remainder
    to %rdx. Division by zero or quotient overflow traps.
```
