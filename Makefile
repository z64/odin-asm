LESSONS := \
	01_first_template \
	02_tied_rotation \
	03_clamp_with_scratch \
	04_divmod_pins \
	05_buffer_checksum \
	06_width_views \
	07_simd_groups \
	08_atomic_counter \
	09_timestamp_counter \
	10_cpuid \
	11_zero_buffer \
	12_dot_product

.PHONY: all solutions

all: solutions

solutions:
	@set -e; for lesson in $(LESSONS); do \
		echo "==> $$lesson/solution"; \
		odin run "$$lesson/solution"; \
	done
