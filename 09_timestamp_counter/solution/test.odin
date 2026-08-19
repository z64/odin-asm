package main

read_timestamp :: asm() -> (low, high: u32) [
	low  = %eax,
	high = %edx,
] {
	lfence
	rdtsc
}

join_timestamp :: proc(low, high: u32) -> u64 {
	return u64(high)<<32 | u64(low)
}

main :: proc() {
	low1, high1 := read_timestamp()
	low2, high2 := read_timestamp()
	first := join_timestamp(low1, high1)
	second := join_timestamp(low2, high2)
	assert(first != 0)
	assert(second >= first)
}
