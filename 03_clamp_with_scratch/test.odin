package main

// Use a scratch copy of x. Replace it with low or high only when out of range,
// then copy the final value to r.
clamp_i64 :: asm(x, low, high: i64) -> (r: i64) {
	// TODO: add scratch binding(s) and implement the template.
}

main :: proc() {
	assert(clamp_i64(-20, -10, 10) == -10)
	assert(clamp_i64(4, -10, 10) == 4)
	assert(clamp_i64(99, -10, 10) == 10)
}
