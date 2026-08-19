# Lesson 12: SIMD Dot Product

Build a complete SSE2 kernel that computes the dot product of two `f32`
buffers, four elements at a time. Dot products are common in audio processing,
geometry, image filters, and numerical code.

## Task

Add scratch bindings and implement initialization, the vector loop, horizontal
reduction, and scalar result extraction. The supplied tests use non-negative
lengths divisible by four; this focused kernel does not need a scalar tail.

The template needs these unpinned scratch registers:

```text
acc: #simd[4]f32   packed running sums
lhs: #simd[4]f32   unaligned load, product, then reduction shuffles
rhs: #simd[4]f32   unaligned load from the second buffer
i:   i64           element index
```

Check for zero length before the first load. Address element `i` as
`[pointer + i*4]`, because each `f32` occupies four bytes. After the loop, use
two shuffle-and-add stages to combine all four accumulator lanes, then move its
low scalar lane to `result`.

## Instruction Reference

```text
xorps destination, source
    Bitwise XOR packed values. XOR a vector register with itself to zero it.
movups destination, memory
    Load four f32 values without requiring alignment.
mulps destination, source_register
    Multiply four f32 lanes.
addps destination, source
    Add four f32 lanes.
movaps destination, source
    Copy a 128-bit vector register.
shufps destination, source, immediate
    Select and rearrange lanes according to an 8-bit immediate.
movss destination, source
    Copy the low f32 lane.
```

Use `0x4e` to exchange the low and high lane pairs, add, then use `0xb1` to
exchange adjacent lanes and add again. The loop also needs `xor`, `cmp`, `jge`,
`add`, and `jl` with the same meanings used in earlier lessons.

Load both inputs with `movups` before multiplying. The legacy `mulps` memory
form can require 16-byte alignment, which ordinary Odin arrays do not promise.
