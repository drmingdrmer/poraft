CARGO ?= cargo

all: ci

ci: fmt-check clippy test doc

check:
	$(CARGO) check --all-targets --all-features

test:
	$(CARGO) test --all-targets --all-features

fmt:
	$(CARGO) fmt --all

fmt-check:
	$(CARGO) fmt --all -- --check

clippy:
	$(CARGO) clippy --all-targets --all-features -- -D warnings

doc:
	RUSTDOCFLAGS="-D warnings" $(CARGO) doc --all-features --no-deps

install-tools:
	rustup component add rustfmt clippy

clean:
	$(CARGO) clean

.PHONY: all ci check test fmt fmt-check clippy doc install-tools clean
