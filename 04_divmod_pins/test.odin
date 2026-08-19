package main

// Arrange bytes/pages in %rax and leftover in %rdx. Form the zero-extended
// dividend in %rdx:%rax, then divide it by page_size.
page_split :: asm(bytes, page_size: u64) -> (pages, leftover: u64) {
	// TODO: add the fixed-register bindings and implement the template.
}

main :: proc() {
	pages, leftover := page_split(10_000, 4_096)
	assert(pages == 2)
	assert(leftover == 1_808)

	pages, leftover = page_split(12_288, 4_096)
	assert(pages == 3)
	assert(leftover == 0)
}
