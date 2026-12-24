
# SAP BTP Generator (btp-generator)

Installs yo and @cbs-consulting/generator-btp when the container is created, and starts the generator when you open the container. The generator sets up your project with its own dev container.



## First start

1. When the container is created, it installs `yo` and `@cbs-consulting/generator-btp`.
2. When you open the container, the generator starts and asks about your project. Choose **Bootstrap a new CAP project** for a new project, and keep `.` as the target directory.
3. When it finishes, it has replaced this Template's `devcontainer.json` with your project's own. Rebuild the container to switch to it:
   - VS Code: run **Dev Containers: Rebuild Container**.
   - Dev Container CLI: run `devcontainer up --workspace-folder . --remove-existing-container` on your computer. Without `--remove-existing-container`, the old container is used again.

If you cancel the generator, it starts again the next time you open the container.

## Good to know

- **Use an empty folder.** In an empty folder the generator overwrites files without asking. If the folder has other files, it asks before it overwrites one. `.git`, `.github` and `.DS_Store` don't count as other files.
- **If it asks to overwrite `.devcontainer/devcontainer.json`, answer yes.** Otherwise the folder keeps the Template's container and the generator starts again.
- **Not every menu entry creates a project.** "Add best practices to UI5 apps in a CAP project" and "Setup Azure DevOps configuration" are for existing projects and don't write a `devcontainer.json`.
- **If you enter another target directory, your project is in that folder.** Open that folder instead of rebuilding.
- **The generator needs a terminal.** Without one, for example in CI, the container starts and prints the command to run. See [Non-interactive runs](https://github.com/cbs-consulting/generator-btp#answers) for how to pass the answers in a file.


---

_Note: This file was auto-generated from the [devcontainer-template.json](https://github.com/cbs-consulting/container-templates/blob/main/src/btp-generator/devcontainer-template.json).  Add additional notes to a `NOTES.md`._
