package main

import "core:simd"

scale_f32x4 :: asm(values, factor: #simd[4]f32) -> (r: #simd[4]f32) [
	values -> r,
] {
	mulps r, factor
}

scale_f64x2 :: asm(values, factor: #simd[2]f64) -> (r: #simd[2]f64) [
	values -> r,
] {
	mulpd r, factor
}

scale :: asm{scale_f32x4, scale_f64x2}

main :: proc() {
	v32: #simd[4]f32 = {1, -2, 3.5, 4}
	f32: #simd[4]f32 = {2, 2, 2, 2}
	r32 := scale(v32, f32)
	assert(simd.extract(r32, 0) == 2 && simd.extract(r32, 1) == -4)
	assert(simd.extract(r32, 2) == 7 && simd.extract(r32, 3) == 8)

	v64: #simd[2]f64 = {1.5, -4}
	f64: #simd[2]f64 = {3, 3}
	r64 := scale(v64, f64)
	assert(simd.extract(r64, 0) == 4.5 && simd.extract(r64, 1) == -12)
}
