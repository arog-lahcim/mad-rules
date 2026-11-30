# Agent notes (Mad Rules)

## Rule scope: stay generic

Rules in this repository are for **generic** agent harness behavior (Cursor,
OpenCode / OpenChamber via `instructions`, and similar hosts). They must never be
bound to a specific company, client, or personal machine layout.

- Do **not** hard-code project names, company names, internal codenames, or identifying URLs in `rules/*.mdc`.
- Use placeholders (`TICKET-123`, `your-org`) in examples.
- Machine-specific clone maps and employer GitLab conventions belong in a **private** overlay, not here.

## Hosts

| Host | Deploy target |
|------|----------------|
| **Cursor** | `~/.cursor/rules/*.mdc` (copy or symlink via `scripts/install-rules.sh`) |
| **OpenCode / OpenChamber** | Same files on disk; add globs to `instructions` in `~/.config/opencode/opencode.json` (see private **agents-config** INSTALL if you have access, or INSTALL.md here) |

Process **skills** (commit messages, MCP install, Jira, etc.) live in **mad-skills** — separate INSTALL, separate repository.

## Editing `.mdc` files

- YAML frontmatter: `description` (short), `alwaysApply: true` or `globs` as appropriate.
- Prefer linking to a skill by name (`mad-git-commit`) rather than duplicating long procedures.
- After edits, run `./scripts/audit-public-rules.sh`.
- When a rule references a new skill or plugin, update [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## Relationship to private overlay

If the user has a private `agents-config` checkout, its rules are deployed **after**
mad-rules and win on filename collisions. Do not merge private-only content into
this repository to “simplify” install.