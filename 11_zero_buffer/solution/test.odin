package main

zero_buffer :: asm(data: [^]u8, count: i64) [
	zero: u64,
	i:    i64,
] {
	xor zero, zero
	xor i, i
	cmp i, count
	jge .done
.loop:
	mov [data + i], zero
	add i, 8
	cmp i, count
	jl .loop
.done:
}

main :: proc() {
	data := [24]u8{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24}
	zero_buffer(raw_data(data[:]), 16)
	for i in 0..<16 {
		assert(data[i] == 0)
	}
	for i in 16..<len(data) {
		assert(data[i] == u8(i + 1))
	}

	zero_buffer(raw_data(data[:]), 0)
	assert(data[16] == 17)
}
