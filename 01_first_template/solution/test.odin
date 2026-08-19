package main

seconds_to_milliseconds :: asm(seconds: u64) -> (r: u64) {
	mov  r, seconds
	imul r, r, 1000
}

main :: proc() {
	assert(seconds_to_milliseconds(0) == 0)
	assert(seconds_to_milliseconds(2) == 2_000)
	assert(seconds_to_milliseconds(15) == 15_000)
}
