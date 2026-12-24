# Changelog

Notable changes to the Templates and the agent skill are listed here. The
format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). The
Templates and the plugin each have their own
[semantic version](https://semver.org/).

## Unreleased

### Changed

- `btp-generator` 1.1.0: the generator starts again after a cancel until the
  project is set up, runs with `--force` in an empty folder, and works without
  a terminal. Pinned to Node.js 24, `yo@8` and `@cbs-consulting/generator-btp@1`.
- Plugin 0.1.1: the skill describes the `--answers` way and the causes of a
  failed first start, and no longer promises UI5 projects.
- Pull requests now test each Template and check its version. Publishing runs
  only from `main` in `cbs-consulting/container-templates`.
- Pull requests need a changelog line or the label "no changelog".
- `AGENTS.md` tells coding agents how to work in this repository.

### Removed

- Dependabot auto-merge.

## 2026-11-19

### Added

- Plugin 0.1.0: agent skill for starting projects from the Templates.

## 2026-09-03

### Added

- `btp-generator` 1.0.0: Template that runs the SAP BTP generator on first
  start.
