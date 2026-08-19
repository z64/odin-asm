# Lesson 01: Your First Template

Implement `seconds_to_milliseconds` so it converts a duration in seconds to
milliseconds.

Run it with:

```sh
odin run test.odin -file
```

An asm template is declared with typed inputs and results. Its body uses Intel
operand order: destination first, source second. Bare names refer to operands;
physical registers would have a `%` prefix.

## Task

Write the asm body so all assertions pass. Do not change the signature or
`main`. This first lesson needs no binding block: initialize the result from the
input and then perform the conversion.

## Instruction Reference

```text
mov destination, source
    Copy source into destination.

imul destination, source, immediate
    Multiply source by the integer constant and write the low 64 bits to
    destination. Those bits are the same for signed and unsigned multiplication.
```

Both instructions here operate on `u64` registers.
