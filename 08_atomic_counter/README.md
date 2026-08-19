# Lesson 08: Atomic Counter

Finish by implementing atomic fetch-add, the primitive behind many counters and work
allocators. It adds a delta to shared memory and returns the value from before
the addition.

## Task

Add the required tie and write the two-line locked `xadd` sequence described
below. The tie is essential: `old` begins as `delta`, then the instruction
overwrites it with the previous memory value.

## Instruction Reference

```text
lock
xadd [pointer], register
```

`lock` is a prefix written on its own line immediately before the instruction.
For `xadd [p], old`, the machine atomically performs:

```text
temporary = *p
*p = *p + old
old = temporary
```

The memory destination is required for `lock`. Odin checks prefix legality and
infers the memory, flags, and side effects from the instruction. `#clobber
memory` and `#volatile` therefore need not be written explicitly here.

The test is deliberately single-threaded so it stays focused on template
semantics. The `lock` prefix is what makes the completed operation safe when
multiple threads use the same address.
