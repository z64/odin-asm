package main

checksum :: asm(data: [^]u8, len: i64) -> (result: u64) [
	sum:  u64,
	byte: u64,
	byte8: u8 = byte,
	i:    i64,
] {
	xor sum, sum
	xor i, i
	cmp i, len
	jge .done
.loop:
	xor byte, byte
	mov byte8, [data + i]:u8
	add sum, byte
	add i, 1
	cmp i, len
	jl .loop
.done:
	mov result, sum
}

main :: proc() {
	data := [6]u8{10, 20, 30, 40, 50, 60}
	assert(checksum(raw_data(data[:]), len(data)) == 210)
	assert(checksum(raw_data(data[:]), 3) == 60)
	assert(checksum(raw_data(data[:]), 0) == 0)
}
