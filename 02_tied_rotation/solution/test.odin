package main

rotate_left :: asm(x: u32, $count: u8) -> (r: u32) [
	x -> r,
] {
	rol r, count
}

main :: proc() {
	assert(rotate_left(0x1234_5678, 8) == 0x3456_7812)
	assert(rotate_left(0x8000_0001, 1) == 0x0000_0003)
	assert(rotate_left(0xDEAD_BEEF, 0) == 0xDEAD_BEEF)
}
