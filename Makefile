# Default goal
.DEFAULT_GOAL := help

SRC_DIR := src/bin
TARGET_DIR := target/debug

# Automatically find all binaries (without extensions)
BINS := $(basename $(notdir $(wildcard src/bin/*.rs)))

# Colors for output
CYAN := \033[36m
RESET := \033[0m

# --- Commands ------------------------------------------------------

help: ## Show available make commands
	@echo ""
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(CYAN)%-20s$(RESET) %s\n", $$1, $$2}'
	@echo ""
	@echo "Detected binaries:"
	@for b in $(BINS); do echo "  $(CYAN)make $$b$(RESET)"; done
	@echo ""

build: ## Build all binaries in release mode
	cargo build --release --bins

build-%: ## Build a specific binary in release mode, e.g. make build-lifetimes
	cargo build --release --bin $*

run-%: ## Run a specific binary (alias for make <name>)
	cargo run --bin $*

test: ## Run all tests
	cargo test

test-%: ## Run tests for a specific binary, e.g. make test-lifetimes
	cargo test --bin $*

clean: ## Remove build artifacts
	cargo clean

update: ## Update dependencies
	cargo update

fmt: ## Format code
	cargo fmt

fmt-check: ## Check if code is formatted correctly
	cargo fmt -- --check

check: ## Check code for errors without building
	cargo check

clippy: ## Run clippy linter
	cargo clippy -- -D warnings

watch-%: ## Watch and re-run a binary on file changes (requires cargo-watch)
	cargo watch -x "run --bin $*"

new: ## Create a new work file, e.g. make new name=lifetimes
	@if [ -z "$(name)" ]; then \
		echo "ERROR: Please provide a binary name, e.g. make new name=lifetimes"; \
		exit 1; \
	fi
	@FILE="$(SRC_DIR)/$(name).rs"; \
	if [ -f $$FILE ]; then \
		echo "ERROR: $$FILE already exists!"; \
		exit 1; \
	fi; \
	cp template.rs $$FILE
	@echo "+ Created $(SRC_DIR)/$(name).rs"

# --- Auto-generated rules ------------------------------------------

# For every file in src/bin/<name>.rs, create a rule:
# `make <name>` → runs `cargo run --bin <name>`
$(BINS):
	cargo run --bin $@

# --- Debugging -----------------------------------------------------

debug-%: ## Build and debug a specific binary, e.g. make debug-lifetimes
	@echo "+ Building debug binary: $*"
	cargo build --bin $*
	@echo "+ Launching debugger"
	rust-gdb $(TARGET_DIR)/$*

.PHONY: $(BINS) help build test clean update fmt fmt-check check clippy new debug
