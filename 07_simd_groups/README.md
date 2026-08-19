# Lesson 07: SIMD and asm Groups

Implement overloaded vector scaling for four `f32` lanes and two `f64` lanes.
Odin chooses the appropriate asm template from the argument types.

## Task

Add a tie and instruction body to each overload so both vector types are scaled
lane by lane. Keep the supplied `asm` group.

`#simd[4]f32` and `#simd[2]f64` are both 128-bit vector values allocated to XMM
registers. The factor is supplied as a vector with the scalar repeated in every
lane. A tie makes each result begin as its `values` input.

## Instruction Reference

```text
mulps destination, source  Multiply four packed f32 lanes independently.
addps destination, source  Add four packed f32 lanes independently.
mulpd destination, source  Multiply two packed f64 lanes independently.
```

The `ps` suffix means packed single precision and `pd` means packed double
precision. These SSE2 instructions are available on every AMD64 CPU.

An asm group provides explicit overloading:

```odin
name :: asm{variant_a, variant_b}
```
