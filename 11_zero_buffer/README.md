# Lesson 11: Clear a Buffer

Implement the core of a buffer-clearing routine with 64-bit stores. Allocators,
cryptographic code, and runtime libraries commonly need small specialized
memory operations where the size and alignment contract is known by the caller.

## Task

Add scratch bindings and implement a loop that stores eight zero bytes per
iteration. The input `count` is a byte count and, for this focused kernel, the
caller guarantees that it is non-negative and divisible by eight.

The template needs two unpinned scratch registers:

```text
zero: u64   value written by every store
i:    i64   byte offset from data
```

Initialize both scratches to zero. Check for an empty range before entering the
loop, store `zero` to `[data + i]`, and advance `i` by eight until it reaches
`count`. This template has no result; its purpose is entirely the memory side
effect, which Odin infers from the store.

## Instruction Reference

```text
xor destination, source
    Bitwise exclusive-or. XOR a register with itself to produce zero.

mov [base + index], source
    Store source to memory. A u64 source makes this an eight-byte store.

add destination, immediate
    Increase the byte offset.

cmp left, right
jge label
jl label
    Compare signed values and branch to a local template label.
```

The unaligned AMD64 integer store used here is valid for any byte address. A
production general-purpose clear routine would also handle a remainder smaller
than eight bytes; that tail is intentionally outside this lesson's contract.
