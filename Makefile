SHELL := /bin/bash

ROOT_DIR := $(CURDIR)

.PHONY: help tree structure doctor bootstrap

help:
	@echo "Workspace OS"
	@echo ""
	@echo "make tree       - show workspace structure (shallow)"
	@echo "make structure  - generate structure.txt"
	@echo "make doctor     - validate workspace control files exist"
	@echo "make bootstrap  - create local convenience symlinks"

tree:
	@find . -maxdepth 3 | sort

structure:
	@echo "📊 Generating workspace structure..."
	@if command -v tree >/dev/null 2>&1; then \
		tree -I 'node_modules|.next|dist|.git|bun.lockb|pnpm-lock.yaml' -L 4 --dirsfirst > structure.txt; \
		echo "✅ structure.txt generated with tree"; \
	else \
		find . -not -path "*/node_modules/*" -not -path "*/.next/*" -not -path "*/dist/*" -not -path "*/.git/*" | sort > structure.txt; \
		echo "✅ structure.txt generated with find"; \
	fi

doctor:
	@test -f "$(ROOT_DIR)/AGENTS.md" || (echo "Missing AGENTS.md" && exit 1)
	@test -f "$(ROOT_DIR)/README.md" || (echo "Missing README.md" && exit 1)
	@test -f "$(ROOT_DIR)/PLAN.md" || (echo "Missing PLAN.md" && exit 1)
	@test -f "$(ROOT_DIR)/TASKS.md" || (echo "Missing TASKS.md" && exit 1)
	@test -f "$(ROOT_DIR)/WORKSPACE_AGENT_ROUTING.md" || (echo "Missing WORKSPACE_AGENT_ROUTING.md" && exit 1)
	@test -f "$(ROOT_DIR)/WORKSPACE_CONVENTIONS.md" || (echo "Missing WORKSPACE_CONVENTIONS.md" && exit 1)
	@test -f "$(ROOT_DIR)/SESSION_PROMPT.md" || (echo "Missing SESSION_PROMPT.md" && exit 1)
	@test -f "$(ROOT_DIR)/GEMINI.md" || (echo "Missing GEMINI.md" && exit 1)
	@test -f "$(ROOT_DIR)/ANTIGRAVITY.md" || (echo "Missing ANTIGRAVITY.md" && exit 1)
	@test -f "$(ROOT_DIR)/.codex/system.md" || (echo "Missing .codex/system.md" && exit 1)
	@test -f "$(ROOT_DIR)/.codex/workflow.md" || (echo "Missing .codex/workflow.md" && exit 1)
	@test -f "$(ROOT_DIR)/.codex/definition-of-done.md" || (echo "Missing .codex/definition-of-done.md" && exit 1)
	@test -f "$(ROOT_DIR)/.codex/prompts/workspace-master.md" || (echo "Missing .codex/prompts/workspace-master.md" && exit 1)
	@test -d "$(ROOT_DIR)/docs/workspace" || (echo "Missing docs/workspace" && exit 1)
	@test -d "$(ROOT_DIR)/docs/reports" || (echo "Missing docs/reports" && exit 1)
	@test -d "$(ROOT_DIR)/catalog" || (echo "Missing catalog" && exit 1)
	@test -f "$(ROOT_DIR)/catalog/repos.yaml" || (echo "Missing catalog/repos.yaml" && exit 1)
	@test -f "$(ROOT_DIR)/catalog/owners.yaml" || (echo "Missing catalog/owners.yaml" && exit 1)
	@test -f "$(ROOT_DIR)/catalog/active.yaml" || (echo "Missing catalog/active.yaml" && exit 1)
	@test -f "$(ROOT_DIR)/catalog/repo-commands.yaml" || (echo "Missing catalog/repo-commands.yaml" && exit 1)
	@test -d "$(ROOT_DIR)/clients" || (echo "Missing clients" && exit 1)
	@test -d "$(ROOT_DIR)/products" || (echo "Missing products" && exit 1)
	@test -d "$(ROOT_DIR)/experiments" || (echo "Missing experiments" && exit 1)
	@test -d "$(ROOT_DIR)/oss" || (echo "Missing oss" && exit 1)
	@test -d "$(ROOT_DIR)/external" || (echo "Missing external" && exit 1)
	@test -d "$(ROOT_DIR)/infra" || (echo "Missing infra" && exit 1)
	@test -d "$(ROOT_DIR)/tools" || (echo "Missing tools" && exit 1)
	@test -d "$(ROOT_DIR)/runs" || (echo "Missing runs" && exit 1)
	@echo "Workspace OS doctor OK"

bootstrap:
	@./scripts/bootstrap-workspace.sh
