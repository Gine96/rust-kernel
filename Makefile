# Default to debug profile, but can be overridden: make build PROFILE=release
PROFILE ?= debug

# Cargo flags based on profile
ifeq ($(PROFILE),release)
	CARGO_FLAGS = --release
else
	CARGO_FLAGS =
endif

build:
	cargo build --target aarch64-unknown-none $(CARGO_FLAGS)

run: build
	qemu-system-aarch64 -machine virt -cpu cortex-a57 -nographic -serial mon:stdio -kernel target/aarch64-unknown-none/$(PROFILE)/rust-kernel

objdump: build
	aarch64-linux-gnu-objdump -d target/aarch64-unknown-none/$(PROFILE)/rust-kernel

# Debug targets
debug: build
	qemu-system-aarch64 -machine virt -cpu cortex-a57 -nographic -serial mon:stdio \
		-kernel target/aarch64-unknown-none/$(PROFILE)/rust-kernel \
		-s -S

gdb:
	aarch64-linux-gnu-gdb -x .gdbinit

# Convenience targets for release builds
build-release:
	$(MAKE) build PROFILE=release

run-release:
	$(MAKE) run PROFILE=release

objdump-release:
	$(MAKE) objdump PROFILE=release

.PHONY: build run objdump build-release run-release objdump-release debug gdb	