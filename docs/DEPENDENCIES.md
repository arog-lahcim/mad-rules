# Dependencies (Mad Rules)

Mad Rules deploy **only** `.mdc` workspace rules. Skills, Cursor plugins, and MCP
servers are separate layers — install them per host documentation.

## What rules do not install

| Layer | Typical install |
|-------|-----------------|
| Process skills | [mad-skills](https://github.com/arog-lahcim/mad-skills) INSTALL |
| Cursor marketplace plugins | Cursor Settings → Plugins (e.g. **Superpowers**) |
| Built-in Cursor skills | Shipped with Cursor (e.g. `visualize`) |
| MCP servers | Host MCP config or mad-skills `mad-install-mcp-servers` |

If you use a private **agents-config** overlay, its `docs/dependencies.md` has the
full manifest (plugins, MCP keys) for your machine.

## Public rule to dependency

| Rule | Recommended skill or plugin | Required? |
|------|---------------------------|-----------|
| `git-worktree-implementation` | Superpowers skill `using-git-worktrees` | Strongly recommended when using linked worktrees |
| `mad-git-commit` | Mad Skills `mad-git-commit` | Required for commits per rule text |
| `mad-open-mr` | `gh` / `glab` on PATH | Required when opening PRs/MRs |
| `chat-image-display` | Cursor `visualize` skill | Required for inline visuals in Cursor chat |
| `implementation-plan` | — | Optional; agent-requestable rule |
| `mr-thread-resolve` | — | Standalone |
| `plan-progress-bars` | — | Standalone |
| `simple-tests` | — | Standalone |
| `dockerfile-layer-order` | — | Standalone |
| `container-restart-loop-diagnosis` | — | Standalone |

## Recommended Cursor plugins

| Plugin | Why |
|--------|-----|
| **Superpowers** | Supplies `using-git-worktrees` and process skills; `git-worktree-implementation` references it and hook-injected `using-superpowers` |
| **Postman** | API design and testing (`api-engineer` skill) — helpful, not referenced by rule name |

Install from the **Cursor plugin marketplace**. Versions are not pinned in this public repo.

## Superpowers and worktrees

The worktree rule tells agents to follow `using-git-worktrees` for creation and to skip
Superpowers’ “finishing a development branch” menu in favor of ship-by-default behavior
(`mad-open-mr`). Without Superpowers, implement worktrees using native `git worktree`
and your own conventions.

## After installing rules

1. Install [mad-skills](https://github.com/arog-lahcim/mad-skills) (at minimum `mad-git-commit` if you use the commit rule).
2. Install **Superpowers** from the Cursor marketplace if you use `git-worktree-implementation`.
3. Optional: private agents-config for overlay rules, MCP manifest, and plugin version pins.