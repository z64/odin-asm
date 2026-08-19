package main

count_below :: asm(values: [^]i64, len, threshold: i64) -> (result: i64) [
	count: i64,
	pred:  i64,
	predb: u8 = pred,
	value: i64,
	i:     i64,
] {
	xor count, count
	xor i, i
	cmp i, len
	jge .done
.loop:
	mov value, [values + i*8]
	xor pred, pred
	cmp value, threshold
	setl predb
	add count, pred
	add i, 1
	cmp i, len
	jl .loop
.done:
	mov result, count
}

main :: proc() {
	values := [7]i64{-8, 10, 3, -1, 20, 3, 0}
	assert(count_below(raw_data(values[:]), len(values), 3) == 3)
	assert(count_below(raw_data(values[:]), len(values), 100) == 7)
	assert(count_below(raw_data(values[:]), 0, 3) == 0)
}
