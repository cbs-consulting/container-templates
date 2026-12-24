# Copilot instructions

Follow [AGENTS.md](../AGENTS.md) at the repository root. It holds the layout, the test commands
and the rules CI enforces.

The short version:

- A changed Template needs a new `version` in its `devcontainer-template.json`, or it is not published.
- Every Template has a test script `test/<template>.sh`.
- `plugin.json` and `.claude-plugin/plugin.json` stay identical apart from `$schema`.
- Every pull request adds a line under `## Unreleased` in `CHANGELOG.md`, or gets the label `no changelog`.
- GitHub Actions are pinned by commit SHA.
