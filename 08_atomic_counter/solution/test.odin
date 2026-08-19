package main

atomic_fetch_add :: asm(counter: ^i64, delta: i64) -> (old: i64) [
	delta -> old,
] {
	lock
	xadd [counter], old
}

main :: proc() {
	counter: i64 = 10
	assert(atomic_fetch_add(&counter, 5) == 10)
	assert(counter == 15)
	assert(atomic_fetch_add(&counter, -3) == 15)
	assert(counter == 12)
}
