# Lesson 03: Clamp With Scratch

Implement a signed clamp suitable for constraining a sensor reading to an
allowed range. The implementation introduces a named scratch register and local
labels.

## Task

Add a scratch register and write the control flow for values below, inside, and
above the range. Copy the final scratch value to `r` only after the comparisons
are finished.

`value: i64` in the binding block declares an allocator-chosen scratch register.
Scratch is internal to the template, is early-clobbered so it cannot alias an
input, and has no value until the body initializes it. Labels beginning with
`.` are local and are mangled separately for every template instantiation.

## Instruction Reference

```text
mov destination, source  Copy source to destination.
cmp left, right          Set flags as though left - right were computed.
jge label                Jump when left >= right, using signed comparison.
jle label                Jump when left <= right, using signed comparison.
jmp label                Jump unconditionally.
```

`cmp` does not modify either operand. Odin infers its flags effect.
