.PHONY: check check-tests secrets hooks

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
