package main

// Pin the two result halves to the registers written by rdtsc.
read_timestamp :: asm() -> (low, high: u32) {
	// TODO: add the pins and replace these placeholders with lfence and rdtsc.
	xor low, low
	xor high, high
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
