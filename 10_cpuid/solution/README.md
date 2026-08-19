# Lesson 10 Solution

The tied pins model `%eax` and `%ecx` as read-write registers. The other two
pins model fixed outputs only. This gives the allocator a complete description
even though `cpuid` itself has no written operands.
