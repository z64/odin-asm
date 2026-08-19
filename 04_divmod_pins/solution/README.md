# Lesson 04 Solution

`bytes` enters and `pages` exits through `%rax`; `%rdx` is cleared before the
division and exits as `leftover`. The explicit operand is `page_size`.
