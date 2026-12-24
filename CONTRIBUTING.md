# Contributing

Thank you for helping to improve the cbs Dev Container Templates. This guide
explains how to propose a change. The rules that CI enforces are collected in
[AGENTS.md](AGENTS.md); they apply to people and coding agents alike.

By taking part in this project you agree to follow our
[Code of Conduct](CODE_OF_CONDUCT.md). To report a security problem, follow the
[Security Policy](SECURITY.md) instead of opening an issue.

## Reporting bugs and requesting features

Search the [existing issues](https://github.com/cbs-consulting/container-templates/issues)
first. If nothing matches, open a new issue with the bug report or feature
request form. For a larger change, such as a new Template, open an issue before
you start so we can agree on the approach.

## Making a change

1. Fork the repository and create a branch from `main`.
2. Open the repository in its dev container. It comes with Node.js, Docker and
   the [Dev Container CLI](https://github.com/devcontainers/cli) preinstalled.
   Outside the container, install the CLI with
   `npm install -g @devcontainers/cli`.
3. Make your change. Each Template lives in `src/<template>/` and contains a
   `devcontainer-template.json` plus a `.devcontainer/` folder. See the
   [Templates specification](https://containers.dev/implementors/templates/)
   for the format.
4. Bump the `version` in the Template's `devcontainer-template.json`, following
   [Semantic Versioning](https://semver.org/).
5. Test the Template in a new temporary folder each time. The Dev Container
   CLI reuses the container of a folder it has started before, so a second run
   in the same folder does not test your change. Copy the Template's
   `.devcontainer/` folder there and start the container:

   ```sh
   # A subfolder, because `cds init` rejects the dot in names that mktemp creates.
   test_dir="$(mktemp -d)/template-test"
   mkdir "$test_dir"
   cp -r src/<template>/.devcontainer "$test_dir/"
   devcontainer up --workspace-folder "$test_dir"
   ```

   If the Template has options, replace their `${templateOption:...}`
   placeholders with test values in the copy first.

6. Update [README.md](README.md) if you added a Template or changed how one
   behaves. Update the agent skill in
   [`skills/container-templates/SKILL.md`](skills/container-templates/SKILL.md)
   too, so coding agents know about the new Template or behaviour.

   The skill ships as a plugin with two manifests, `plugin.json` and
   `.claude-plugin/plugin.json`. If you change the skill or a manifest, bump
   the `version` in both, and keep them identical apart from `$schema`.
7. Add a line under "Unreleased" in [CHANGELOG.md](CHANGELOG.md) that describes
   the change for users. A pull request that changes nothing a user notices,
   such as a CI or documentation fix, gets the label "no changelog" instead.
   Dependabot pull requests need neither.
8. Open a pull request against `main` and fill in the template.

Pull requests are merged through a merge queue. Once the checks pass and the
pull request is approved, choose **Merge when ready**: GitHub tests it on top
of `main` and the pull requests queued ahead of it, and merges it when the
checks pass there too. You don't have to update your branch with `main`
first.

Every pull request needs two checks, which also run in the merge queue:
**Changelog entry** (step 7) and **Test**. **Test** passes when both of these
jobs pass:

- **Test templates** starts each Template in an empty folder and checks what it
  creates. It runs `test/<template>.sh`, so a new Template needs such a script.
  You can run it yourself where Docker and the Dev Container CLI are installed.
- **Check versions** fails if a Template changed but its `version` did not, or if
  that version is already published. It also fails if the two plugin manifests
  differ.

After the merge, the new version is published to
`ghcr.io/cbs-consulting/container-templates`. Only `main` of this repository is
published, never a fork or another branch.

Dependabot opens pull requests for new versions of the actions and Dev Container
Features. A maintainer reviews and queues them like any other pull request. If
one changes a Template, bump the Template's `version` in it first.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/), for example
`feat(btp-generator): add Java feature` or `fix: correct registry namespace`.
Keep each pull request to one topic; it is squashed into a single commit when
merged.

## License

By contributing you agree that your contribution is licensed under the
[Apache License 2.0](LICENSE), the license of this project.
