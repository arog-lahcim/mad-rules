# Mad Rules

Public **Cursor / OpenCode agent rules** (`.mdc`): worktrees, merge requests,
testing discipline, containers, and chat conventions. Generic — no binding to a
single employer or machine layout.

Process **skills** live in [mad-skills](https://github.com/arog-lahcim/mad-skills)
(separate install). An optional **private overlay** (extra rules + install scripts)
may exist in a private `agents-config` repository if your account has access.

## Rules

- [`git-worktree-implementation`](rules/git-worktree-implementation.mdc) — feature work in linked worktrees; ship by default
- [`implementation-plan`](rules/implementation-plan.mdc) — local implementation plans
- [`mad-git-commit`](rules/mad-git-commit.mdc) — conventional commits via Mad Skills
- [`mad-open-mr`](rules/mad-open-mr.mdc) — open GitLab MRs and GitHub PRs
- [`mr-thread-resolve`](rules/mr-thread-resolve.mdc) — who resolves review threads
- [`plan-progress-bars`](rules/plan-progress-bars.mdc) — slice progress in status replies
- [`simple-tests`](rules/simple-tests.mdc) — lean test additions
- [`dockerfile-layer-order`](rules/dockerfile-layer-order.mdc) — Dockerfile layer ordering
- [`container-restart-loop-diagnosis`](rules/container-restart-loop-diagnosis.mdc) — diagnose Docker restart loops
- [`chat-image-display`](rules/chat-image-display.mdc) — inline visuals in Cursor chat
- [`original-technical-terms`](rules/original-technical-terms.mdc) — original technical terms, not calques

## Install with an agent

Paste this prompt into a new agent chat:

```text
Install Mad Rules from https://github.com/arog-lahcim/mad-rules — fetch
https://raw.githubusercontent.com/arog-lahcim/mad-rules/main/INSTALL.md and
follow it interactively.
```

The agent loads and follows [INSTALL.md](INSTALL.md) (host choice, deploy path,
optional Mad Skills and private overlay).

## Manual install

```bash
git clone git@github.com:arog-lahcim/mad-rules.git /path/to/mad-rules
cd /path/to/mad-rules
./scripts/install-rules.sh --target ~/.cursor/rules --copy
```

For OpenChamber / OpenCode `instructions` merge and Cledar-specific rules, use
**agents-config** when available — see its INSTALL.md.

## Dependencies

Rules are one layer. Skills (Mad Skills), optional **Superpowers**, and MCP are
documented in [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## Maintainers

Before merging changes under `rules/`:

```bash
./scripts/audit-public-rules.sh
```

See [docs/PUBLISHING.md](docs/PUBLISHING.md).