# Lesson 06: Width Views and Predicates

Implement a routine that counts signed values below a threshold. The interesting
part is converting comparison flags into an integer without a branch.

## Task

Declare the scratch registers and width-view, then write a loop in which only
values below `threshold` contribute one. Remember to check for an empty input
before loading memory.

`pred` is a 64-bit scratch register. `predb: u8 = pred` is a width-view: both
names refer to the same physical register, but `predb` names its low byte. The
full register is zeroed before writing that byte, making its final 64-bit value
exactly zero or one.

## Instruction Reference

```text
mov dst, [address]  Load an i64 because dst is an i64 register.
cmp left, right     Set flags from signed/unsigned-neutral subtraction.
setl byte_dst       Write 1 when left < right as signed values, otherwise 0.
setg byte_dst       Write 1 when left > right as signed values, otherwise 0.
add dst, src        Add src into dst.
```

`setl` and `setg` only write eight bits. They do not clear the rest of the
register, which is why `xor pred, pred` comes first.
