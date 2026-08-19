# Lesson 06 Solution

`setl` writes the signed less-than predicate into the low-byte view. Zeroing
the complete register first makes `pred` safe to add as an `i64`.
