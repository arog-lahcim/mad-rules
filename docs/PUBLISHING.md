# Publishing policy (mad-rules)

Public rules must stay **generic**: no company names, client hostnames, personal
account handles, or machine-specific clone paths.

## Forbidden in `rules/*.mdc` and `AGENTS.md`

- Organization or client identifiers
- Internal project codenames
- Personal or org-specific Git remote paths used as hard requirements
- Paths such as `~/my/`, `~/cledar/`, dotfiles source trees for a specific user
- Chamber or homelab host patterns (`chamber-N`)

Use placeholders (`TICKET-123`, `your-org`, `~/src/your-repo`) instead.

Rules that cannot be redacted belong in a **private** overlay repository, not here.

## Gate before merge

From the repository root:

```bash
./scripts/audit-public-rules.sh
```

Exit code must be `0`. Extend `PATTERNS` in the script when you discover new
forbidden tokens; update this document in the same change.

## Manual review

The audit script catches known strings only. Read the full diff for:

- Accidental paste of URLs or emails
- Examples that imply a single employer’s workflow
- Copy-paste from private overlay rules

## README vs rules

`README.md` may link to public GitHub repositories. Do not put local-only paths
in rule bodies; short generic install paths (`~/.cursor/rules`) are fine.