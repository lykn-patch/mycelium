# Makefile for the Mycelium Project

SHELL := /bin/bash
.NOTPARALLEL:

# Optional host paths (for example CARGO, DENO or LYKN_SOURCE); never committed.
-include Makefile.local

# Build the CLI and stage its macros from one immutable local source checkout.
LYKN_VERSION := 0.6.0
LYKN_REVISION := c12e0da7373079be16b7f06a6cf45687a486242c
LYKN_SOURCE ?= ../lang/.worktrees/0.6.x
CARGO ?= cargo
DENO ?= deno
LYKN := $(CURDIR)/bin/lykn
DENO_BIN := $(shell command -v "$(DENO)" 2>/dev/null)
ifneq ($(DENO_BIN),)
export PATH := $(dir $(DENO_BIN)):$(CURDIR)/bin:$(PATH)
endif
export DENO_DIR ?= $(CURDIR)/target/toolchain/cache/deno
export XDG_CACHE_HOME ?= $(CURDIR)/target/toolchain/cache/xdg

# ANSI color codes
BLUE := \033[1;34m
GREEN := \033[1;32m
YELLOW := \033[1;33m
RED := \033[1;31m
CYAN := \033[1;36m
RESET := \033[0m

# Variables
PROJECT_NAME := Mycelium
CODE_NAME := mycelium
GIT_COMMIT := $(shell git rev-parse --short HEAD 2>/dev/null || echo "unknown")
GIT_BRANCH := $(shell git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
BUILD_TIME := $(shell date -u '+%Y-%m-%dT%H:%M:%SZ')

# Packages in publish order (umbrella first)
PACKAGES := mycl mycl-html

# All .lykn source files (for lint/format)
LYKN_SRC := $(shell find packages -name '*.lykn' -not -path '*/tests/*')
LYKN_TESTS := $(shell find packages -name '*_test.lykn')

# Git remotes to push to
GIT_REMOTES := github codeberg
REMOTE_github := git@github.com:oxur/$(CODE_NAME).git
REMOTE_codeberg := ssh://git@codeberg.org/oxur/$(CODE_NAME).git


# Default target
.DEFAULT_GOAL := help

# Help target
.PHONY: help
help:
	@echo ""
	@echo "$(CYAN)╔══════════════════════════════════════════════════════════╗$(RESET)"
	@echo "$(CYAN)║$(RESET) $(BLUE)$(PROJECT_NAME) Build System$(RESET)                                    $(CYAN)║$(RESET)"
	@echo "$(CYAN)╚══════════════════════════════════════════════════════════╝$(RESET)"
	@echo ""
	@echo "$(GREEN)Building:$(RESET)"
	@echo "  $(YELLOW)make bootstrap$(RESET)        - Build pinned local Lykn and stage matching macros"
	@echo "  $(YELLOW)make build$(RESET)            - Build workspace under target/lykn/build/"
	@echo "  $(YELLOW)make dist$(RESET)             - Stage packages under target/lykn/dist/"
	@echo ""
	@echo "$(GREEN)Testing & Quality:$(RESET)"
	@echo "  $(YELLOW)make test$(RESET)             - Run all tests"
	@echo "  $(YELLOW)make test-html$(RESET)        - Run mycl-html tests only"
	@echo "  $(YELLOW)make syntax$(RESET)           - Check semantics of all source and test files"
	@echo "  $(YELLOW)make lint$(RESET)             - Lint Lykn source and tests"
	@echo "  $(YELLOW)make format$(RESET)           - Format all .lykn source files"
	@echo "  $(YELLOW)make check$(RESET)            - Semantic checks + source lint + build + tests"
	@echo ""
	@echo "$(GREEN)Cleaning:$(RESET)"
	@echo "  $(YELLOW)make clean$(RESET)            - Remove only target/lykn/ application output"
	@echo ""
	@echo "$(GREEN)Publishing (via lykn publish):$(RESET)"
	@echo "  $(YELLOW)make publish$(RESET)          - Publish all packages to JSR and npm"
	@echo "  $(YELLOW)make publish-jsr$(RESET)      - Publish all packages to JSR"
	@echo "  $(YELLOW)make publish-npm$(RESET)      - Publish all packages to npm"
	@echo "  $(YELLOW)make publish-dry-run$(RESET)  - Verify packages can be published"
	@echo ""
	@echo "$(GREEN)Utilities:$(RESET)"
	@echo "  $(YELLOW)make push$(RESET)             - Push to all git remotes"
	@echo "  $(YELLOW)make info$(RESET)             - Show build information"
	@echo "  $(YELLOW)make check-tools$(RESET)      - Verify required tools are installed"
	@echo ""
	@echo "$(CYAN)Current status:$(RESET) Branch: $(GIT_BRANCH) | Commit: $(GIT_COMMIT)"
	@echo ""

# Info target
.PHONY: info
info:
	@echo ""
	@echo "$(CYAN)╔══════════════════════════════════════════════════════════╗$(RESET)"
	@echo "$(CYAN)║$(RESET)  $(BLUE)Build Information$(RESET)                                       $(CYAN)║$(RESET)"
	@echo "$(CYAN)╚══════════════════════════════════════════════════════════╝$(RESET)"
	@echo ""
	@echo "$(GREEN)Project:$(RESET)"
	@echo "  Name:           $(PROJECT_NAME)"
	@echo "  Build Time:     $(BUILD_TIME)"
	@echo ""
	@echo "$(GREEN)Packages:$(RESET)"
	@for pkg in $(PACKAGES); do \
		ver=$$(grep '"version"' packages/$$pkg/deno.json | head -1 | sed 's/.*: *"\(.*\)".*/\1/'); \
		echo "  @lykn/$$pkg      v$$ver"; \
	done
	@echo ""
	@echo "$(GREEN)Git:$(RESET)"
	@echo "  Branch:         $(GIT_BRANCH)"
	@echo "  Commit:         $(GIT_COMMIT)"
	@echo ""
	@echo "$(GREEN)Tools:$(RESET)"
	@echo "  lykn:           $$("$(LYKN)" --version 2>/dev/null || echo 'not found')"
	@echo "  Lykn source:    $(LYKN_REVISION)"
	@echo "  Deno:           $$("$(DENO)" --version 2>/dev/null | head -1 || echo 'not found')"
	@echo ""

# Check tools target
.PHONY: check-tools
check-tools:
	@set -eu; \
	command -v "$(DENO)" >/dev/null || { echo "Deno is missing; set DENO in Makefile.local" >&2; exit 1; }; \
	test -x "$(LYKN)" || { echo "Local Lykn is missing; run make bootstrap" >&2; exit 1; }; \
	test "$$("$(LYKN)" --version)" = "lykn $(LYKN_VERSION)" || { echo "Expected Lykn $(LYKN_VERSION); run make bootstrap" >&2; exit 1; }; \
	test "$$(cat bin/lykn-revision 2>/dev/null)" = "$(LYKN_REVISION)" || { echo "Local CLI revision mismatch; run make bootstrap" >&2; exit 1; }; \
	test "$$(cat target/toolchain/testing/.lykn-revision 2>/dev/null)" = "$(LYKN_REVISION)" || { echo "Local macro revision mismatch; run make bootstrap" >&2; exit 1; }; \
	test -f target/toolchain/testing/mod.lykn; \
	test -f target/toolchain/testing/macros.js

.PHONY: bootstrap lykn-revision
lykn-revision:
	@echo "$(LYKN_REVISION)"

bootstrap:
	@set -eu; \
	source=$$(cd "$(LYKN_SOURCE)" && pwd -P); \
	test "$$(git -C "$$source" rev-parse HEAD)" = "$(LYKN_REVISION)" || { echo "Expected Lykn source $(LYKN_REVISION) in $$source" >&2; exit 1; }; \
	test -z "$$(git -C "$$source" status --porcelain --untracked-files=no)" || { echo "Lykn source has tracked changes; use a clean pinned checkout" >&2; exit 1; }; \
	(cd "$$source" && "$(CARGO)" build --locked --release --bin lykn --target-dir "$(CURDIR)/target/toolchain/cargo"); \
	test "$$("$(CURDIR)/target/toolchain/cargo/release/lykn" --version)" = "lykn $(LYKN_VERSION)"; \
	mkdir -p bin target/toolchain/testing; \
	cp "$(CURDIR)/target/toolchain/cargo/release/lykn" bin/lykn; \
	for file in deno.json mod.lykn macros.js helpers.js; do cp "$$source/packages/testing/$$file" "target/toolchain/testing/$$file"; done; \
	printf '%s\n' "$(LYKN_REVISION)" > bin/lykn-revision; \
	printf '%s\n' "$(LYKN_REVISION)" > target/toolchain/testing/.lykn-revision; \
	echo "Built local Lykn $(LYKN_VERSION) from $(LYKN_REVISION)"

# ─────────────────────────────────────────────────────────
# Building
# ─────────────────────────────────────────────────────────

# Use the native workspace build; never generate files alongside source.
.PHONY: build
build: check-tools
	@"$(LYKN)" build

# Stage publishable packages through the CLI without publishing them.
.PHONY: dist
dist: build
	@echo "$(BLUE)Staging packages for publishing...$(RESET)"
	@"$(LYKN)" dist
	@echo "$(GREEN)✓ Dist staging complete$(RESET)"
	@echo "$(CYAN)→ Contents:$(RESET)"
	@set -eu; for pkg in $(PACKAGES); do \
		count=$$(find target/lykn/dist/$$pkg -name '*.js' | wc -l | tr -d ' '); \
		size=$$(cat target/lykn/dist/$$pkg/*.js | wc -c | tr -d ' '); \
		echo "  @lykn/$$pkg: $$count file(s), $$size bytes"; \
	done

# ─────────────────────────────────────────────────────────
# Testing & Quality
# ─────────────────────────────────────────────────────────

.PHONY: test
test: build
	@"$(LYKN)" test $(LYKN_TESTS)
	@echo "$(GREEN)✓ All tests passed$(RESET)"

.PHONY: test-html
test-html: build
	@echo "$(BLUE)Running mycl-html tests...$(RESET)"
	@"$(LYKN)" test packages/mycl-html/tests/
	@echo "$(GREEN)✓ mycl-html tests passed$(RESET)"

.PHONY: lint
lint: check-tools
	@"$(LYKN)" lint packages/

.PHONY: syntax
syntax: check-tools
	@"$(LYKN)" check $(LYKN_SRC) $(LYKN_TESTS)

.PHONY: format
format: check-tools
	@"$(LYKN)" fmt -w $(LYKN_SRC) $(LYKN_TESTS)

.PHONY: check
check: syntax lint test
	@echo ""
	@echo "$(GREEN)✓ All checks passed (semantics + source lint + build + test)$(RESET)"
	@echo ""

# ─────────────────────────────────────────────────────────
# Cleaning
# ─────────────────────────────────────────────────────────

.PHONY: clean
clean:
	@echo "$(BLUE)Cleaning target/lykn/ application output...$(RESET)"
	@rm -rf target/lykn/
	@echo "$(GREEN)✓ Clean complete$(RESET)"

# ─────────────────────────────────────────────────────────
# Publishing — uses lykn publish (wraps deno publish / npm)
# ─────────────────────────────────────────────────────────

.PHONY: publish
publish: publish-jsr publish-npm

.PHONY: publish-jsr
publish-jsr: check-tools
	@echo "$(BLUE)Publishing to JSR...$(RESET)"
	@"$(LYKN)" publish --jsr
	@echo "$(GREEN)✓ Published to JSR$(RESET)"

.PHONY: publish-npm
publish-npm: check-tools
	@echo "$(BLUE)Publishing to npm...$(RESET)"
	@"$(LYKN)" publish --npm
	@echo "$(GREEN)✓ Published to npm$(RESET)"

.PHONY: publish-dry-run
publish-dry-run: check-tools
	@echo "$(BLUE)Dry run (JSR)...$(RESET)"
	@"$(LYKN)" publish --jsr --dry-run
	@echo ""
	@echo "$(BLUE)Dry run (npm)...$(RESET)"
	@"$(LYKN)" publish --npm --dry-run
	@echo ""
	@echo "$(GREEN)✓ Dry run complete$(RESET)"

# ─────────────────────────────────────────────────────────
# Git utilities
# ─────────────────────────────────────────────────────────

.PHONY: remotes
remotes:
	@echo "$(BLUE)Configuring git remotes...$(RESET)"
	@for remote in $(GIT_REMOTES); do \
		case $$remote in \
			github)   url="$(REMOTE_github)"   ;; \
			codeberg) url="$(REMOTE_codeberg)" ;; \
		esac; \
		if git remote get-url $$remote >/dev/null 2>&1; then \
			echo "  $(YELLOW)⊙$(RESET) $$remote already exists ($$url)"; \
		else \
			git remote add $$remote $$url; \
			echo "  $(GREEN)✓$(RESET) Added $$remote → $$url"; \
		fi; \
	done
	@echo "$(GREEN)✓ Remotes configured$(RESET)"

.PHONY: push
push:
	@echo "$(BLUE)Pushing changes...$(RESET)"
	@for remote in $(GIT_REMOTES); do \
		echo "$(CYAN)• $$remote:$(RESET)"; \
		git push $$remote main && git push $$remote --tags; \
		echo "$(GREEN)✓ Pushed$(RESET)"; \
	done

.PHONY: tag
tag:
	@if [ -z "$(PKG)" ] || [ -z "$(VER)" ]; then \
		echo "$(RED)Error: PKG and VER variables required$(RESET)"; \
		echo "Usage: make tag PKG=mycl VER=0.0.1"; \
		echo "       make tag PKG=mycl-html VER=0.1.0"; \
		exit 1; \
	fi
	@echo "$(BLUE)Tagging $(PKG)-v$(VER)...$(RESET)"
	@git tag "$(PKG)-v$(VER)"
	@echo "$(GREEN)✓ Tagged $(PKG)-v$(VER)$(RESET)"
	@echo "$(CYAN)→ Run 'make push' to push the tag$(RESET)"
