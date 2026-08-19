package main

dot_f32 :: asm(a, b: [^]f32, count: i64) -> (result: f32) [
	acc: #simd[4]f32,
	lhs: #simd[4]f32,
	rhs: #simd[4]f32,
	i:   i64,
] {
	xorps acc, acc
	xor   i, i
	cmp   i, count
	jge   .reduce
.loop:
	movups lhs, [a + i*4]
	movups rhs, [b + i*4]
	mulps  lhs, rhs
	addps  acc, lhs
	add    i, 4
	cmp    i, count
	jl     .loop
.reduce:
	movaps lhs, acc
	shufps lhs, lhs, 0x4e
	addps  acc, lhs
	movaps lhs, acc
	shufps lhs, lhs, 0xb1
	addps  acc, lhs
	movss  result, acc
}

main :: proc() {
	a := [8]f32{1, 2, 3, 4, 5, 6, 7, 8}
	b := [8]f32{8, 7, 6, 5, 4, 3, 2, 1}
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 8) == 120)
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 4) == 60)
	assert(dot_f32(raw_data(a[:]), raw_data(b[:]), 0) == 0)
}
