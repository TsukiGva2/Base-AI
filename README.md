# Base-AI

A Go repository template for AI-assisted development: an AI agent writes the code, automated checks catch the mechanical mistakes, and an AI reviewer comments on what the checks cannot judge.

## What's included

- **`AGENTS.md`**: the rules coding agents follow (scope, error handling, logging, tests, secrets). `CLAUDE.md` points to it.
- **`make check`**: the single command that must pass before a change is done:
  - `golangci-lint` with a strict config (bans `panic`, `fmt.Print*`, ignored errors; enforces `log/slog` style);
  - `go test -race ./...`;
  - fails if a changed package has no tests;
  - `gitleaks` over the whole git history.
- **Pre-commit hook**: `gitleaks` on staged changes (`make hooks`).
- **CI** (`.github/workflows/ci.yml`): runs `make check` on every push to `main` and every pull request.
- **PR-Agent review** (`.github/workflows/pr-agent.yml`): an AI reviewer (Claude Sonnet 5.5 via OpenRouter) that describes each pull request and reviews only what the linters cannot catch: logic bugs, missing tests, security design and naming.
  Example: [#1](https://github.com/TsukiGva2/Base-AI/pull/1), with the generated description, the review and the run cost.

## Start a new project

1. Create a repository from this template.
2. Rename the module and enable the hooks:
   ```bash
   make init MODULE=github.com/<owner>/<name>
   ```
3. To enable AI review, add an `OPENROUTER_API_KEY` repository secret.
4. Run `make check`.

## Contributions

This is a personal template and showcase. Pull requests from outside are not accepted, but you are welcome to use it as a template for your own projects.
