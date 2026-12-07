ALL_GO_MOD_DIRS := $(shell find . -type f -name 'go.mod' -exec dirname {} \; | sort)

GO ?= go
GOLANGCI_LINT ?= $(GO) tool -modfile=internal/tools/go.mod golangci-lint

.PHONY: go-mod-tidy
go-mod-tidy: $(ALL_GO_MOD_DIRS:%=go-mod-tidy/%)
go-mod-tidy/%: DIR=$*
go-mod-tidy/%: crosslink
	@echo "$(GO) mod tidy in $(DIR)" \
		&& cd $(DIR) \
		&& $(GO) mod tidy -compat=1.27

.PHONY: go-mod-tidy lint lint-fix
lint lint-fix: go-mod-tidy
	$(GOLANGCI_LINT) run $(LINT_FLAGS) $(ARGS)
lint-fix: LINT_FLAGS := --fix