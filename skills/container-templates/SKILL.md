---
name: container-templates
description: >-
  Starts a new SAP BTP or CAP project from the cbs Dev Container Templates
  (ghcr.io/cbs-consulting/container-templates), and fixes a template container or
  generator that does not start. Use when the user wants to create a new BTP or CAP
  project in a dev container, asks for a cbs template such as btp-generator, or
  reports a problem with one.
license: Apache-2.0
---

# cbs Dev Container Templates

A template turns an empty folder into a dev container. When the container is opened, it
runs a project generator. The generator writes the real project, including its own
`devcontainer.json`, and the user then rebuilds the container into that project
environment. Until that file is replaced, the generator starts each time the container is
opened. The README of <https://github.com/cbs-consulting/container-templates> lists
the templates and the ways to apply them; read it instead of guessing.

## Pick a template

| Template | Use it for |
| --- | --- |
| `btp-generator` | A new SAP CAP project on BTP. Runs `yo @cbs-consulting/btp`. |

If the README lists templates that are not in this table, the README is right.

No template creates a UI5 project on its own. The generator's UI5 entry adds linting and
TypeScript settings to UI5 apps (`app/<name>/ui5.yaml`) that already exist in a CAP
project. If the user wants UI5, start with a CAP project, add the app there, for example
with the Fiori tools, and then run `yo @cbs-consulting/btp:ui5` in the project.

## Check before you apply

1. **The folder is new or empty.** Run `ls -A`. If it has files, ask the user before you
   go on. Never overwrite an existing `.devcontainer/`; suggest a new folder instead.
   `devcontainer templates apply` replaces an existing `devcontainer.json` without asking,
   and in an empty folder the generator overwrites files without asking too.
2. **The folder name is valid.** Only letters, numbers, `_` and `-`, starting with a letter,
   number or `_`, at most 64 characters. `cds init` refuses other names, such as `my.app`.
3. **Docker runs.** `docker info` must succeed. If it fails, ask the user to start Docker
   Desktop, Rancher Desktop or Podman with Docker compatibility. Don't install Docker for
   them.
4. **A way to open the container.** Either VS Code with the Dev Containers extension, or
   the Dev Container CLI (`devcontainer --version`; install with
   `npm install -g @devcontainers/cli`).

## Apply the template

With the CLI, from inside the new folder:

```bash
devcontainer templates apply \
  --template-id ghcr.io/cbs-consulting/container-templates/btp-generator \
  --workspace-folder .
```

In VS Code the user runs **Dev Containers: Add Dev Container Configuration Files…**,
chooses **Show All Definitions** and enters the same template ID. If the CLI is missing
and the user does not want it, they can also copy `src/<template>/.devcontainer/` from the
repository.

## First start

The generator asks questions that only the user can answer. Never make up the answers.
Offer both ways and let the user choose.

### The user answers in a terminal

Don't start the container from your own shell. Tell the user to:

1. Open the folder in VS Code and choose **Reopen in Container**, or run
   `devcontainer up --workspace-folder .` in their own terminal.
2. Choose **Bootstrap a new CAP project**, keep `.` as the target directory and answer the
   other questions.
3. Rebuild the container when the setup prints "Your project environment is ready".

### You pass the answers

This needs the Dev Container CLI. Ask the user for the answers first. The
[answer keys](https://github.com/cbs-consulting/generator-btp/blob/main/skills/generator-btp/references/answers.md)
list every question and its default; ask at least for the project name, the customer name
and whether they use Azure DevOps, and if so for the repository URL. Then run, from inside
the folder:

```bash
devcontainer up --workspace-folder . < /dev/null
devcontainer exec --workspace-folder . yo @cbs-consulting/btp:cap --force --answers '{
  "projectName": "Bookshop",
  "customerName": "Acme",
  "useAzureDevOps": false
}'
```

Without a terminal, the first command only prints how to start the generator. `--force`
overwrites files without asking, so use it only in an empty folder.

### Rebuild

- VS Code: **Dev Containers: Rebuild Container**.
- Dev Container CLI: `devcontainer up --workspace-folder . --remove-existing-container`.
  Without `--remove-existing-container`, the CLI uses the old container again.

After the rebuild the template is done. The project's `devcontainer.json` belongs to the
project now; change it there, not in the template.

## When something fails

| Symptom | What to do |
| --- | --- |
| `denied` or `unauthorized` when pulling from `ghcr.io` | The templates and features are public. A stale login causes this: run `docker logout ghcr.io` and try again. |
| Pull hangs or times out | Check the network or the corporate proxy with the user. Docker needs the proxy too, not only the shell. |
| `npm install -g yo@8 @cbs-consulting/generator-btp@1` fails | Usually the npm registry or proxy. In the container terminal run `npm config get registry` and retry the install. |
| The generator stopped or the user cancelled it | It starts again when the container is opened again. To start it at once, run the command that the setup printed in the container terminal, then rebuild. |
| "The generator asks questions and needs a terminal" | The container was started without an interactive terminal. Use one of the two ways under "First start". |
| "`cds init` failed" although `cds --version` works | Usually the folder name. Check it against the rule under "Check before you apply", and rename the folder outside the container. |
| "This folder has no project environment yet", or the generator starts again after a rebuild | The template's `.devcontainer/devcontainer.json` is still there. Either the generator did not finish, the user answered no when it asked to overwrite that file, they entered another target directory (open that folder instead), or they chose the UI5 or Azure DevOps entry, which don't write one. |
| After `devcontainer up` the old environment is still there | Rebuild with `--remove-existing-container`. |

For anything else, look at the container log (VS Code: **Dev Containers: Show Container
Log**) before you change files. Report bugs in a template at
<https://github.com/cbs-consulting/container-templates/issues>.
