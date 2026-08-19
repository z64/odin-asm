# Lesson 05: Buffer Checksum

Implement a simple additive checksum over a byte buffer. This is not a
cryptographic checksum; it is a compact exercise in pointers, memory operands,
scratch state, and loops.

## Task

Declare scratch registers for the sum, current byte, and index. Write a loop so
every byte contributes once. The empty-buffer test requires checking the length
before the first load.

The call passes `raw_data(data[:])`, a multi-pointer to the first byte, and a
length. `[data + i]:u8` is a memory operand with an explicit one-byte access
size. `byte8` is a low-byte width-view of `byte`, so the loaded byte can later
be read as a zero-extended `u64`.

## Instruction Reference

```text
xor r, r                 Set r to zero.
cmp left, right          Compare values by setting flags from left - right.
jge label                Jump on signed left >= right.
jl label                 Jump on signed left < right.
mov byte_dst, [address]:u8  Load one byte from memory.
add destination, source  Add source into destination.
mov destination, source  Copy source into destination.
```

Zero the complete `byte` register before loading through its `byte8` view; an
8-bit write does not clear the upper bits. The effective address `[data + i]`
adds a byte offset because `i` is a raw register index in assembly; Odin does
not scale it based on the pointer type. The memory and flags effects are
inferred from the instructions.
