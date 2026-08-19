package main

// Keep a running u64 sum, a byte offset, and a zero-extended byte value in
// scratch registers. Check for an empty buffer before entering the loop.
checksum :: asm(data: [^]u8, len: i64) -> (result: u64) {
	// TODO: add scratch/width-view bindings and implement the template.
}

main :: proc() {
	data := [6]u8{10, 20, 30, 40, 50, 60}
	assert(checksum(raw_data(data[:]), len(data)) == 210)
	assert(checksum(raw_data(data[:]), 3) == 60)
	assert(checksum(raw_data(data[:]), 0) == 0)
}
