# Shortcuts for `uv run factory`. Run `make` to list them.
.DEFAULT_GOAL := help
.PHONY: help run review approve ship watch status

RAW ?= raw_data
export T BY RAW

need-ticket = @[ -n "$$T" ] || { echo "Name a ticket, for example: make $@ T=DATA-104"; exit 1; }

help: ## List these commands
	@awk -F ':.*## ' '/^[a-z]+:.*## / { printf "  make %-9s %s\n", $$1, $$2 }' Makefile

run: ## Work on a ticket with Claude: make run T=DATA-104
	$(need-ticket)
	@uv run factory run "$$T"

review: ## Read what an approver needs to know: make review T=DATA-104
	$(need-ticket)
	@uv run factory review "$$T"

approve: ## Approve a waiting change and ship it: make approve T=DATA-104 BY=you
	$(need-ticket)
	@[ -n "$$BY" ] || { echo "Say who approves: make approve T=$$T BY=your-name"; exit 1; }
	@uv run factory approve "$$T" --by "$$BY"

ship: ## Ship a change that is ready: make ship T=DATA-104
	$(need-ticket)
	@uv run factory ship "$$T"

watch: ## Test new data and open draft tickets: make watch RAW=raw_data_incident
	@uv run factory watch --raw "$$RAW"

status: ## List every run
	@uv run factory status
