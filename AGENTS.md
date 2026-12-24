# Agent instructions

Instructions for AI coding agents (Claude Code, Codex, OpenCode, Copilot and others) working in
this repository. People are welcome to read them too. What the Templates do is in the
[README](README.md); [CONTRIBUTING.md](CONTRIBUTING.md) goes through a change step by step.

## What this repository is

The cbs Dev Container Templates, which start new SAP BTP projects in a pre-configured container. A
push to `main` publishes every new version to `ghcr.io/cbs-consulting/container-templates`.

| Path | What it is |
| --- | --- |
| `src/<template>/` | One Template: `devcontainer-template.json`, its docs and the `.devcontainer/` folder that users get. |
| `test/<template>.sh` | Starts the Template in an empty folder and checks what it creates. |
| `test/versions.sh` | Fails when a Template changed without a new version, or the version is already published. |
| `skills/container-templates/SKILL.md` | Agent skill for users, published as a plugin in the cbs Agentic Marketplace. |
| `plugin.json`, `.claude-plugin/plugin.json` | The plugin manifests. |
| `.devcontainer/` | The dev container for working on this repository, not a Template. |

## Commands

| What | Command |
| --- | --- |
| Test a Template | `bash test/btp-generator.sh` |
| Versions of changed Templates | `bash test/versions.sh origin/main` (compares commits, asks ghcr.io) |

The Template test needs Docker and the Dev Container CLI; the repository's own dev container has
both. It takes several minutes. If you can't run it, say so when you report results.

## Rules

- **A changed Template needs a new version** in its `devcontainer-template.json`. The publish step
  skips a version that is already in the registry, so the change would never reach anyone.
- **Every Template has a `test/<template>.sh`.** CI fails without it.
- **The two plugin manifests stay identical** apart from `$schema`. Raise `version` in both when the
  skill or a manifest changes.
- **The Dev Container CLI version is the same** in `check.yml` and `publish.yml`.
- **Every pull request adds a line under `## Unreleased` in `CHANGELOG.md`**, written for users,
  or gets the label `no changelog`.
- **GitHub Actions are pinned by commit SHA,** with the version in a comment.
- **The required checks are called "Test" and "Changelog entry",** as in every cbs-consulting
  repository. Renaming one blocks every merge until the branch rule is changed too.

## Conventions

- **Docs move with behavior.** Update the README and the skill when a Template is added or behaves
  differently.
- **Formatting.** `.editorconfig` holds the rules; two spaces in JSON and YAML.
- **Writing style.** Docs, comments, messages and changelog use short, plain sentences and say what
  happens for the user.
- **Commits.** [Conventional Commits](https://www.conventionalcommits.org/), for example
  `feat(btp-generator): add Java feature`. The PR fills in `.github/pull_request_template.md`.

## Don'ts

- Don't skip, disable or loosen a test to make CI pass.
- Don't publish Templates by hand. The workflow does it after the merge.
- Don't commit tokens or `.env*`.
