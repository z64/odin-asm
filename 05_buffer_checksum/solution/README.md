# Lesson 05 Solution

The loop index is a byte offset, so incrementing it by one visits every `u8`.
The full byte scratch is zeroed before its low-byte view is loaded. The scratch
sum is copied to the result only at the exit.
