# Install Mad Rules (interactive)

This guide is written for a **human or agent** performing install step by step.

## 1. Choose host

| Choice | What you get |
|--------|----------------|
| **Cursor** | Rules under `~/.cursor/rules/` |
| **OpenChamber / OpenCode** | Same rule files + `instructions` globs in `~/.config/opencode/opencode.json` |
| **Both** | Cursor deploy + OpenCode merge |

Rules-only is enough for Cursor. OpenChamber needs the OpenCode config step (section 4).

## 2. Clone this repository

Default remote:

```bash
git clone git@github.com:arog-lahcim/mad-rules.git
```

Pick a long-lived directory (for example `~/src/mad-rules` or a folder under your
personal git root). **Confirm the path with the user** — do not assume a single
global layout.

## 3. Deploy rules (Cursor)

From the clone root:

```bash
./scripts/install-rules.sh --target ~/.cursor/rules --copy
```

Use `--symlink` for local development (live edits in the clone).

Reload Cursor or start a new agent chat so rules are picked up.

## 4. OpenChamber / OpenCode (optional)

After rules exist on disk, merge `instructions` so OpenCode loads the same files:

```json
"instructions": [
  "~/.cursor/rules/*.mdc"
]
```

Merge into `~/.config/opencode/opencode.json` without removing other keys (models,
providers, plugins). If you have **agents-config**, run its `install.sh --host
openchamber` for a maintained merge script and Cledar globs.

Restart the OpenChamber / OpenCode backend or start a **new session** after changes.

## 5. Optional private overlay

If you have access to a private **agents-config** repository, prefer its
`install.sh` — it deploys mad-rules plus private rules in the correct order.
Fetch that repo’s INSTALL.md; do not duplicate private URLs here.

## 6. Optional Mad Skills and Superpowers

Skills are **not** bundled in mad-rules. Install via mad-skills:

```text
Install Mad Skills from https://github.com/arog-lahcim/mad-skills — fetch
https://raw.githubusercontent.com/arog-lahcim/mad-skills/main/INSTALL.md and
follow it interactively.
```

If you deploy `git-worktree-implementation`, install the **Superpowers** plugin from
the Cursor marketplace so the `using-git-worktrees` skill is available. See
[docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## 7. Maintainer verify (optional)

Maintainers upstream run:

```bash
./scripts/audit-public-rules.sh
```

End users normally skip this unless verifying a fork before publish.