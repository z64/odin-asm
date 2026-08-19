# Lesson 10: CPU Identification

Implement a wrapper for the AMD64 `cpuid` instruction. Systems code uses this
query before selecting instruction-set-specific implementations.

## Task

Supply all bindings and the instruction body. `leaf` starts in `%eax` and that
same register becomes result `a`; `subleaf` similarly starts in `%ecx` and
becomes `c`. Results `b` and `d` are pinned to `%ebx` and `%edx`.

This requires two tied pins and two output pins:

```text
leaf -> a       fixed to %eax
subleaf -> c    fixed to %ecx
b               fixed to %ebx
d               fixed to %edx
```

The test requests leaf zero, whose `a` result is the highest basic leaf and
whose other three words contain the CPU vendor identifier.

## Instruction Reference

```text
cpuid
    Read the query from %eax and the subleaf from %ecx. Return four u32 words
    in %eax, %ebx, %ecx, and %edx.
```

There are no explicit operands in the instruction body. Every data dependency
must therefore be represented by the bindings.
