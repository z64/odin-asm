package main

// For each i64, compare it with threshold and materialize signed less-than as
// 0 or 1. A low-byte view of a zeroed full-width scratch is useful here.
count_below :: asm(values: [^]i64, len, threshold: i64) -> (result: i64) {
	// TODO: add scratch/width-view bindings and implement the template.
}

main :: proc() {
	values := [7]i64{-8, 10, 3, -1, 20, 3, 0}
	assert(count_below(raw_data(values[:]), len(values), 3) == 3)
	assert(count_below(raw_data(values[:]), len(values), 100) == 7)
	assert(count_below(raw_data(values[:]), 0, 3) == 0)
}
