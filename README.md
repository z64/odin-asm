# Odin asm Template Tutorial

This tutorial teaches Odin's AMD64 `asm` templates through small, practical
implementations. Each lesson contains a `test.odin` program with the template
signature and tests, but little or no implementation. Complete its bindings
and instruction body, then compare your work with `solution/` if needed.

Run a lesson from its directory:

```sh
odin run test.odin -file
```

The tutorial assumes basic familiarity with registers, memory, and arithmetic,
but not experience writing assembly. Odin's inline assembly documentation is
the authoritative language reference:

https://odin-lang.org/docs/inline-asm/

The exercises target AMD64, which is currently the target supported by Odin
`asm` templates.

## Curriculum

| Lesson | Practical task | Template concepts | Assembly concepts |
| --- | --- | --- | --- |
| 01. First template | Convert seconds to milliseconds | Declaration, inputs, results, calls, Intel operand order | `mov`, `imul` |
| 02. Tied rotation | Rotate a packed 32-bit value | Input/output ties, `$` compile-time immediates | Destructive operands, `rol` |
| 03. Clamp with scratch | Clamp a signed sensor reading | Scratch registers, result initialization, labels | `cmp`, conditional jumps, control flow |
| 04. Quotient and remainder | Divide a byte count into pages | Pins combined with a tie, multiple results, implicit operands | `%rax`, `%rdx`, `xor`, `div` |
| 05. Buffer checksum | Sum bytes in a buffer | Pointer inputs, scratch lifetime, memory operands, size annotations, inferred effects | Indexed addressing and loops |
| 06. Count matches | Count values below a threshold | Width views and named scratch at multiple widths | `setl`, low-byte registers, zero-extension by construction |
| 07. Vector scaling | Scale four floats or two doubles | `asm` groups, SIMD parameter classes, overloaded templates | SSE vector moves and multiplication |
| 08. Atomic counter | Atomically add to a shared counter | Tied operands, memory effects, prefixes, side-effecting templates | `lock`, `xadd` |
| 09. Timestamp counter | Read a high-resolution hardware timestamp | Multiple pinned outputs, volatile hardware observations | `%eax`, `%edx`, `lfence`, `rdtsc` |
| 10. CPU identification | Query processor identity and capabilities | Inputs tied to pinned outputs, several fixed registers | `cpuid` leaves and subleaves |
| 11. Buffer clear | Clear a buffer in 64-bit chunks | Side-effect-only templates, scratch registers, inferred memory effects | Wide stores and pointer indexing |
| 12. Dot product | Compute a buffer dot product four lanes at a time | SIMD scratch, indexed memory, labels, scalar extraction | SSE2 packed arithmetic and horizontal reduction |

## Learning Approach

Every lesson follows the same loop:

1. Read the lesson's `README.md` and its instruction reference.
2. Run `odin run test.odin -file` and observe the failing test.
3. Implement only the asm template unless the lesson says otherwise.
4. Run the test again until it exits successfully.
5. Inspect `solution/` after solving, or when you need a hint.

The starter templates are deliberately sparse. Typing the bindings, operands,
and instruction sequence is part of each exercise: recognizing a completed
template is not the same as being able to construct one. Intermediate attempts
may fail either semantic checking or runtime assertions, and both forms of
feedback are useful while learning.

## Scope

The sequence covers the features most useful when authoring templates. It does
not make dedicated exercises out of raw-byte/layout directives, stack
realignment, or explicitly declared clobbers. Those are specialized tools.
Instruction effects such as flags and memory accesses are normally inferred by
Odin; the final lessons make those effects visible without adding redundant
declarations.

## Authoring TODO

- [x] Create Lesson 01 starter, reference, and passing solution.
- [x] Create Lesson 02 starter, reference, and passing solution.
- [x] Create Lesson 03 starter, reference, and passing solution.
- [x] Create Lesson 04 starter, reference, and passing solution.
- [x] Create Lesson 05 starter, reference, and passing solution.
- [x] Create Lesson 06 starter, reference, and passing solution.
- [x] Create Lesson 07 starter, reference, and passing solution.
- [x] Create Lesson 08 starter, reference, and passing solution.
- [x] Create Lesson 09 starter, reference, and passing solution.
- [x] Create Lesson 10 starter, reference, and passing solution.
- [x] Create Lesson 11 starter, reference, and passing solution.
- [x] Create Lesson 12 starter, reference, and passing solution.
- [x] Verify every solution passes.
- [x] Verify every starter fails for the intended reason.
