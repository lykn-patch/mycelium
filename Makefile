# Makefile for the Mycelium Project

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
LYKN := lykn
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
	@echo "  $(YELLOW)make build$(RESET)            - Compile all .lykn source to .js (in-place)"
	@echo "  $(YELLOW)make dist$(RESET)             - Stage packages into dist/ for publishing"
	@echo ""
	@echo "$(GREEN)Testing & Quality:$(RESET)"
	@echo "  $(YELLOW)make test$(RESET)             - Run all tests"
	@echo "  $(YELLOW)make test-html$(RESET)        - Run mycl-html tests only"
	@echo "  $(YELLOW)make lint$(RESET)             - Check lykn syntax for all source files"
	@echo "  $(YELLOW)make format$(RESET)           - Format all .lykn source files"
	@echo "  $(YELLOW)make check$(RESET)            - Build + lint + test"
	@echo ""
	@echo "$(GREEN)Cleaning:$(RESET)"
	@echo "  $(YELLOW)make clean$(RESET)            - Remove compiled .js output and dist/"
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
	@echo "  lykn:           $$($(LYKN) --version 2>/dev/null || echo 'not found')"
	@echo "  Deno:           $$(deno --version 2>/dev/null | head -1 || echo 'not found')"
	@echo ""

# Check tools target
.PHONY: check-tools
check-tools:
	@echo "$(BLUE)Checking for required tools...$(RESET)"
	@command -v $(LYKN) >/dev/null 2>&1 && echo "$(GREEN)✓ lykn found ($$($(LYKN) --version))$(RESET)" || echo "$(RED)✗ lykn not found$(RESET)"
	@command -v deno >/dev/null 2>&1 && echo "$(GREEN)✓ deno found ($$(deno --version | head -1))$(RESET)" || echo "$(RED)✗ deno not found$(RESET)"
	@command -v git >/dev/null 2>&1 && echo "$(GREEN)✓ git found$(RESET)" || echo "$(RED)✗ git not found$(RESET)"
	@test -f project.json && echo "$(GREEN)✓ project.json found$(RESET)" || echo "$(RED)✗ project.json not found$(RESET)"

# ─────────────────────────────────────────────────────────
# Building
# ─────────────────────────────────────────────────────────

# Compile all .lykn to .js in-place (for development and testing)
.PHONY: build
build:
	@echo "$(BLUE)Compiling all packages...$(RESET)"
	@for f in $(LYKN_SRC); do \
		out=$${f%.lykn}.js; \
		$(LYKN) compile $$f -o $$out; \
		echo "  $(GREEN)✓$(RESET) $$(basename $$out)"; \
	done
	@echo "$(GREEN)✓ All packages compiled$(RESET)"

# Stage packages into dist/ for publishing (uses lykn build --dist)
.PHONY: dist
dist: build
	@echo "$(BLUE)Staging packages for publishing...$(RESET)"
	@$(LYKN) build --dist
	@echo "$(GREEN)✓ Dist staging complete$(RESET)"
	@echo "$(CYAN)→ Contents:$(RESET)"
	@for pkg in $(PACKAGES); do \
		count=$$(find dist/$$pkg -name '*.js' 2>/dev/null | wc -l | tr -d ' '); \
		size=$$(cat dist/$$pkg/*.js 2>/dev/null | wc -c | tr -d ' '); \
		echo "  @lykn/$$pkg: $$count file(s), $$size bytes"; \
	done

# ─────────────────────────────────────────────────────────
# Testing & Quality
# ─────────────────────────────────────────────────────────

.PHONY: test
test: build test-html
	@echo "$(GREEN)✓ All tests passed$(RESET)"

.PHONY: test-html
test-html:
	@echo "$(BLUE)Running mycl-html tests...$(RESET)"
	@$(LYKN) test packages/mycl-html/tests/
	@echo "$(GREEN)✓ mycl-html tests passed$(RESET)"

.PHONY: lint
lint:
	@echo "$(BLUE)Checking lykn syntax...$(RESET)"
	@for f in $(LYKN_SRC); do \
		$(LYKN) check $$f; \
		echo "  $(GREEN)✓$(RESET) $$f"; \
	done
	@echo "$(GREEN)✓ All syntax checks passed$(RESET)"

.PHONY: format
format:
	@echo "$(BLUE)Formatting lykn source...$(RESET)"
	@for f in $(LYKN_SRC) $(LYKN_TESTS); do \
		$(LYKN) fmt -w $$f; \
	done
	@echo "$(GREEN)✓ All files formatted$(RESET)"

.PHONY: check
check: lint build test
	@echo ""
	@echo "$(GREEN)✓ All checks passed (lint + build + test)$(RESET)"
	@echo ""

# ─────────────────────────────────────────────────────────
# Cleaning
# ─────────────────────────────────────────────────────────

.PHONY: clean
clean:
	@echo "$(BLUE)Cleaning compiled output...$(RESET)"
	@find packages -name '*.js' -not -path '*/node_modules/*' -delete
	@rm -rf dist/
	@echo "$(GREEN)✓ Clean complete$(RESET)"

# ─────────────────────────────────────────────────────────
# Publishing — uses lykn publish (wraps deno publish / npm)
# ─────────────────────────────────────────────────────────

.PHONY: publish
publish: publish-jsr publish-npm

.PHONY: publish-jsr
publish-jsr:
	@echo "$(BLUE)Publishing to JSR...$(RESET)"
	@$(LYKN) publish --jsr
	@echo "$(GREEN)✓ Published to JSR$(RESET)"

.PHONY: publish-npm
publish-npm:
	@echo "$(BLUE)Publishing to npm...$(RESET)"
	@$(LYKN) publish --npm
	@echo "$(GREEN)✓ Published to npm$(RESET)"

.PHONY: publish-dry-run
publish-dry-run:
	@echo "$(BLUE)Dry run (JSR)...$(RESET)"
	@$(LYKN) publish --jsr --dry-run
	@echo ""
	@echo "$(BLUE)Dry run (npm)...$(RESET)"
	@$(LYKN) publish --npm --dry-run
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
