package main

page_split :: asm(bytes, page_size: u64) -> (pages, leftover: u64) [
	bytes -> pages = %rax,
	leftover      = %rdx,
] {
	xor %rdx, %rdx
	div page_size
}

main :: proc() {
	pages, leftover := page_split(10_000, 4_096)
	assert(pages == 2)
	assert(leftover == 1_808)

	pages, leftover = page_split(12_288, 4_096)
	assert(pages == 3)
	assert(leftover == 0)
}
