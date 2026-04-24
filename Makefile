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

# Pass OTP=123456 for npm accounts with 2FA enabled
NPM_OTP_FLAG := $(if $(OTP),--otp $(OTP),)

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
	@echo "$(GREEN)Publishing:$(RESET)"
	@echo "  $(YELLOW)make publish$(RESET)          - Publish all packages to JSR and npm"
	@echo "  $(YELLOW)make publish-jsr$(RESET)      - Publish all packages to JSR"
	@echo "  $(YELLOW)make publish-npm$(RESET)      - Publish all packages to npm"
	@echo "  $(YELLOW)make publish-one PKG=mycl$(RESET) - Publish a single package"
	@echo "  $(YELLOW)make publish-npm OTP=123456$(RESET) - Publish with 2FA one-time password"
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
# Publishing
# ─────────────────────────────────────────────────────────

.PHONY: publish
publish: publish-npm publish-jsr

.PHONY: publish-jsr
publish-jsr: dist
	@echo ""
	@echo "$(CYAN)╔══════════════════════════════════════════════════════════╗$(RESET)"
	@echo "$(CYAN)║$(RESET) $(BLUE)Publishing $(PROJECT_NAME) Packages to JSR$(RESET)                      $(CYAN)║$(RESET)"
	@echo "$(CYAN)╚══════════════════════════════════════════════════════════╝$(RESET)"
	@echo ""
	@for pkg in $(PACKAGES); do \
		echo "$(CYAN)• Publishing @lykn/$$pkg...$(RESET)"; \
		cd packages/$$pkg && deno publish --allow-slow-types && cd ../..; \
		if [ $$? -eq 0 ]; then \
			echo "  $(GREEN)✓$(RESET) @lykn/$$pkg published to JSR"; \
		else \
			echo "  $(RED)✗$(RESET) Failed to publish @lykn/$$pkg"; \
			exit 1; \
		fi; \
	done
	@echo ""
	@echo "$(GREEN)✓ All packages published to JSR$(RESET)"
	@echo ""

# IMPORTANT: NPM_TOKEN must be an Automation token scoped to the entire
# @lykn org, NOT a single package. A token scoped to @lykn/lykn (or any
# individual package) returns 404 on other @lykn/* packages.
.PHONY: publish-npm
publish-npm: dist
	@echo ""
	@echo "$(CYAN)╔══════════════════════════════════════════════════════════╗$(RESET)"
	@echo "$(CYAN)║$(RESET) $(BLUE)Publishing $(PROJECT_NAME) Packages to npm$(RESET)                      $(CYAN)║$(RESET)"
	@echo "$(CYAN)╚══════════════════════════════════════════════════════════╝$(RESET)"
	@echo ""
	@echo "$(YELLOW)⚠ Ensure NPM_TOKEN is set and scoped to the @lykn org$(RESET)"
	@echo ""
	@for pkg in $(PACKAGES); do \
		echo "$(CYAN)• Publishing @lykn/$$pkg...$(RESET)"; \
		output=$$(cd packages/$$pkg && npm publish --access public $(NPM_OTP_FLAG) 2>&1); \
		result=$$?; \
		cd .; \
		if [ $$result -eq 0 ]; then \
			echo "  $(GREEN)✓$(RESET) @lykn/$$pkg published to npm"; \
		elif echo "$$output" | grep -q "previously published versions\|You cannot publish over"; then \
			echo "  $(YELLOW)⊙$(RESET) @lykn/$$pkg already published, skipping"; \
		elif echo "$$output" | grep -q "404"; then \
			echo "  $(RED)✗$(RESET) Failed to publish @lykn/$$pkg to npm"; \
			echo "  $(YELLOW)→ Check that NPM_TOKEN is scoped to @lykn org$(RESET)"; \
			echo "$$output"; \
			exit 1; \
		else \
			echo "  $(RED)✗$(RESET) Failed to publish @lykn/$$pkg to npm"; \
			echo "$$output"; \
			exit 1; \
		fi; \
	done
	@echo ""
	@echo "$(GREEN)✓ All packages published to npm$(RESET)"
	@echo ""

.PHONY: publish-one
publish-one: dist
	@if [ -z "$(PKG)" ]; then \
		echo "$(RED)Error: PKG variable not set$(RESET)"; \
		echo "Usage: make publish-one PKG=mycl"; \
		echo "       make publish-one PKG=mycl-html"; \
		exit 1; \
	fi
	@echo ""
	@echo "$(CYAN)Publishing @lykn/$(PKG) to npm and JSR...$(RESET)"
	@echo ""
	@echo "$(CYAN)• npm$(RESET)"
	@output=$$(cd packages/$(PKG) && npm publish --access public $(NPM_OTP_FLAG) 2>&1); \
	result=$$?; \
	if [ $$result -eq 0 ]; then \
		echo "  $(GREEN)✓$(RESET) npm"; \
	elif echo "$$output" | grep -q "previously published versions\|You cannot publish over"; then \
		echo "  $(YELLOW)⊙$(RESET) already published to npm, skipping"; \
	else \
		echo "  $(RED)✗$(RESET) npm publish failed"; \
		echo "$$output"; \
		exit 1; \
	fi
	@echo "$(CYAN)• JSR$(RESET)"
	@cd packages/$(PKG) && deno publish --allow-slow-types
	@echo "  $(GREEN)✓$(RESET) JSR"
	@echo ""
	@echo "$(GREEN)✓ @lykn/$(PKG) published$(RESET)"
	@echo ""

.PHONY: publish-dry-run
publish-dry-run: dist
	@echo ""
	@echo "$(CYAN)╔══════════════════════════════════════════════════════════╗$(RESET)"
	@echo "$(CYAN)║$(RESET) $(BLUE)Dry Run: Publishing $(PROJECT_NAME) Packages$(RESET)                   $(CYAN)║$(RESET)"
	@echo "$(CYAN)╚══════════════════════════════════════════════════════════╝$(RESET)"
	@echo ""
	@echo "$(BLUE)Packages in publish order:$(RESET)"
	@i=1; \
	for pkg in $(PACKAGES); do \
		ver=$$(grep '"version"' packages/$$pkg/deno.json | head -1 | sed 's/.*: *"\(.*\)".*/\1/'); \
		echo "  $(YELLOW)$$i.$(RESET) @lykn/$$pkg v$$ver"; \
		i=$$((i+1)); \
	done
	@echo ""
	@echo "$(BLUE)Verifying dist/ contents...$(RESET)"
	@for pkg in $(PACKAGES); do \
		echo "$(CYAN)• @lykn/$$pkg$(RESET)"; \
		if [ -d dist/$$pkg ]; then \
			count=$$(find dist/$$pkg -name '*.js' | wc -l | tr -d ' '); \
			size=$$(cat dist/$$pkg/*.js 2>/dev/null | wc -c | tr -d ' '); \
			echo "  $(GREEN)✓$(RESET) dist/$$pkg/ has $$count file(s), $$size bytes"; \
		else \
			echo "  $(RED)✗$(RESET) dist/$$pkg/ not found — run 'make dist' first"; \
			exit 1; \
		fi; \
	done
	@echo ""
	@echo "$(GREEN)✓ All packages ready for publishing$(RESET)"
	@echo "$(CYAN)→ Run 'make publish' to publish to npm and JSR$(RESET)"
	@echo "$(CYAN)→ Or 'make publish-one PKG=mycl' for a single package$(RESET)"
	@echo ""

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
