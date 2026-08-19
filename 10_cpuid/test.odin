package main

// Tie each query input to the result that reuses its fixed register.
cpuid :: asm(leaf, subleaf: u32) -> (a, b, c, d: u32) {
	// TODO: add the ties and pins, then issue cpuid.
}

main :: proc() {
	max_leaf, vendor_b, vendor_c, vendor_d := cpuid(0, 0)
	assert(max_leaf >= 1)
	assert(vendor_b | vendor_c | vendor_d != 0)

	version, _, _, _ := cpuid(1, 0)
	assert(version != 0)
}
