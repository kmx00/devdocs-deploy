# devdocs-deploy

Drop a fresh copy of the [`devdocs/`](devdocs/) template into any project from the
command line. Cross-platform (Windows, Linux, macOS).

## Why

Agents (and people) lose context between sessions. The [`devdocs/`](devdocs/)
bundle is a project's portable brain — a fixed place for its intent, state, and
rules:

- **`plan.md`** — the intent: what the project is and the goals it pursues.
- **`progress.md`** — the state and history: what's done, in flight, and why each
  notable change happened.
- **`testing.md`** — the proof-driven methodology: nothing is asserted unless a
  test demonstrates it.
- **`references.md`** — research gathered along the way.

Standardizing this folder means every session — human or agent — resumes from the
same ground truth instead of re-deriving intent and constraints from scratch. That
keeps work aligned to the stated goals and resists drift and scope creep. Making
it a one-command deploy means the scaffold is cheap enough to seed into *every*
project, so staying on track is the path of least resistance.

## Install (one line, from the repo root)

**Windows (PowerShell):**

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force; . .\install.ps1
```

**Linux / macOS (bash or zsh):**

```bash
source ./install.sh
```

The installer adds this repo to your `PATH` (per-user, idempotent). New shells
pick it up automatically; the commands above also enable it in the current
shell, so no restart is needed. Move the repo? Re-run the installer.

## Usage

```
devdocs-deploy [TARGET_DIR] [--force]
```

- `TARGET_DIR` — where to drop the folder. Default: current directory.
- `--force` (`-Force` in PowerShell/cmd) — overwrite an existing `devdocs/`.
- `--help` — show usage.

Copies the template to `TARGET_DIR/devdocs`; refuses to overwrite without
`--force`.

```bash
devdocs-deploy                     # into the current directory
devdocs-deploy ../my-project       # into another project
devdocs-deploy ../my-project -Force
```

## Files

| File | Role |
|------|------|
| `devdocs/` | The template that gets copied. |
| `devdocs-deploy` | Deploy command (bash; Linux/macOS/Git Bash). |
| `devdocs-deploy.cmd` / `devdocs-deploy.ps1` | Deploy command (Windows cmd / PowerShell). |
| `install.sh` / `install.ps1` | One-line installers (add repo to `PATH`). |

Each command resolves the `devdocs/` source relative to this repo, so it works
from any directory.

## Uninstall

Remove this repo's folder from your `PATH`:

- **Windows:** `[Environment]::SetEnvironmentVariable('Path', (([Environment]::GetEnvironmentVariable('Path','User') -split ';' | Where-Object { $_ -ne (Get-Location).Path }) -join ';'), 'User')`
- **Linux/macOS:** delete the `# added by devdocs-deploy install.sh` line from `~/.bashrc`, `~/.zshrc`, or `~/.profile`.
