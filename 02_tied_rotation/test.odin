package main

// Bind x and r as one read-write register, then rotate it left by count.
rotate_left :: asm(x: u32, $count: u8) -> (r: u32) {
	// TODO: add the binding and implement the template.
}

main :: proc() {
	assert(rotate_left(0x1234_5678, 8) == 0x3456_7812)
	assert(rotate_left(0x8000_0001, 1) == 0x0000_0003)
	assert(rotate_left(0xDEAD_BEEF, 0) == 0xDEAD_BEEF)
}
