.PHONY: check check-tests secrets hooks init

check:
	golangci-lint run
	go test -race ./...
	$(MAKE) check-tests
	$(MAKE) secrets

check-tests:
	@fail=0; for d in $$(git diff --name-only --diff-filter=AM origin/main...HEAD -- '*.go' ':!*_test.go' | xargs -r -n1 dirname | sort -u); do \
	  ls $$d/*_test.go >/dev/null 2>&1 || { echo "no tests in package $$d"; fail=1; }; \
	done; exit $$fail

secrets:
	gitleaks git . --redact --no-banner

hooks:
	git config core.hooksPath .githooks

# One-time rename after creating a repo from the template: make init MODULE=github.com/you/name
init:
	@test -n "$(MODULE)" || { echo "usage: make init MODULE=github.com/you/name"; exit 1; }
	sed -i 's#github.com/OWNER/PROJECT#$(MODULE)#' go.mod .golangci.yml
	@pkg=$$(basename $(MODULE) | tr 'A-Z' 'a-z' | tr -cd 'a-z0-9'); \
	  printf '// Package %s is the root package of %s.\npackage %s\n' "$$pkg" "$(MODULE)" "$$pkg" > doc.go
	$(MAKE) hooks
