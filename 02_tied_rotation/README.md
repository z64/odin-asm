# Lesson 02: Tied Rotation

Implement a bit rotation used to transform packed 32-bit values. This lesson
adds a compile-time immediate and an input/output tie.

## Task

Make `rotate_left` rotate `x` left by `$count`. Add the binding block and body.
Do not add a `mov`: express through a tie that `r` begins in the same physical
register containing `x`.

```odin
x -> r
```

This is a read-write operand: `r` starts as `x`, the instruction modifies it,
and the final register value is returned as `r`. `$count` must be known at
compile time and is range-checked at each call.

## Instruction Reference

```text
rol destination, count
    Rotate bits in destination left. Bits shifted out of the high end re-enter
    at the low end.
```

For a `u32`, rotating by 8 moves each byte one position to the left, wrapping
the highest byte to the lowest position.
