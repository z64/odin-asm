package main

// Accumulate four products per iteration, then horizontally reduce the lanes.
dot_f32 :: asm(a, b: [^]f32, count: i64) -> (result: f32) {
	// TODO: add accumulator/load/index scratch bindings and implement the kernel.
}

main :: proc() {
	a := [8]f32{1, 2, 3, 4, 5, 6, 7, 8}
	b := [8]f32{8, 7, 6, 5, 4, 3, 2, 1}
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 8) == 120)
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 4) == 60)
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 0) == 0)
}
