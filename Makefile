GO ?= go
GOLANGCI_LINT ?= $(GO) tool -modfile="$(CURDIR)/internal/tools/go.mod" golangci-lint

GO_VERSION := $(shell awk '$$1 == "go" {print $$2; exit}' go.mod)
GO_MOD_DIRS := $(shell find . -type f -name 'go.mod' -exec dirname {} \; | sort)

.PHONY: go-mod-tidy lint lint-fix

go-mod-tidy: $(GO_MOD_DIRS:%=go-mod-tidy/%)

go-mod-tidy/%:
	@echo "$(GO) mod tidy in $*"
	@$(GO) -C "$*" mod tidy -compat=$(GO_VERSION)

lint lint-fix: go-mod-tidy
	$(GOLANGCI_LINT) config verify
	$(GOLANGCI_LINT) run $(LINT_FLAGS) $(ARGS)

lint-fix: LINT_FLAGS := --fix