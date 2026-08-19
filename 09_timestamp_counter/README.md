# Lesson 09: Timestamp Counter

Implement a low-overhead timestamp reader suitable for measuring short sections
of CPU work. The processor returns its 64-bit timestamp as two 32-bit halves.

## Task

Add bindings for both results and implement the template. `low` must be pinned
to `%eax` and `high` to `%edx`, because `rdtsc` writes those fixed registers.
Place an `lfence` before the read so earlier loads and instructions have
completed before the timestamp is sampled.

The test combines the halves in Odin. This counter is useful for profiling, but
it is not a wall clock and its frequency is platform-defined.

## Instruction Reference

```text
lfence
    Wait until prior loads are complete before later instructions execute.

rdtsc
    Read the processor timestamp counter. Write bits 31..0 to %eax and bits
    63..32 to %edx.
```

Both instructions are observable operations, so Odin infers that the template
must not be deleted. No explicit `#volatile` binding is necessary.
