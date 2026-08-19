# Lesson 12 Solution

Separate unaligned loads make no alignment promise about either input buffer.
The vector loop leaves four independent partial sums in `acc`. The first
shuffle-and-add combines lanes two apart; the second combines adjacent lanes,
placing the full dot product in the low lane copied to the scalar result.
