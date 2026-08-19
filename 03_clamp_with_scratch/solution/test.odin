package main

clamp_i64 :: asm(x, low, high: i64) -> (r: i64) [
	value: i64,
] {
	mov value, x
	cmp value, low
	jge .check_high
	mov value, low
	jmp .done
.check_high:
	cmp value, high
	jle .done
	mov value, high
.done:
	mov r, value
}

main :: proc() {
	assert(clamp_i64(-20, -10, 10) == -10)
	assert(clamp_i64(4, -10, 10) == 4)
	assert(clamp_i64(99, -10, 10) == 10)
}
