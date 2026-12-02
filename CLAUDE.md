# CLAUDE.md

AI-oriented project guide for `claude-overlay`. Read this first, then consult
the two companion documents as needed:

- **`.claude/CLAUDE_ARCHITECTURE.md`** — architecture, module map, call graph,
  public API contract, and design rationale.
- **`.claude/CLAUDE_STYLE_GUIDE.md`** — cross-project working principles
  (philosophy, refactoring, error handling, communication, review priorities).
  These are portable conventions shared across projects.

This file covers *conventions for this project*. The architecture doc
details *how this project works*; the style guide governs *how we write code*.

---

## Project Overview

`claude-overlay` is a "Claude readiness" file set that developers copy into
existing repositories to give Claude Code stable, explicit project context from
day one. It is not a library or service — it is a collection of template files
and an installer script.

The overlay provides:

- `template/CLAUDE.md` — a project-guide template, installed as `CLAUDE.md`,
  that the developer fills in once.
- `.claude/CLAUDE_ARCHITECTURE.md` — an architecture-notes template (FOR
  HUMANS / FOR AI dual-audience structure).
- `.claude/CLAUDE_STYLE_GUIDE.md` — portable, tech-stack-independent working
  principles; shared across projects, never edited per-project.
- `.claude/settings.json` — permission rules (allow/deny) for Claude Code's
  tool calls, with a universal deny list for secrets and destructive commands.
- `.claude/commands/` — slash commands that guide Claude through recurring
  tasks (review, wrap-up, publish, documentation, quiz, data-flow, Diátaxis docs).
- `.claude/skills/` — skills that govern how Claude handles specific tasks
  (e.g. `generating-readme` for consistent README generation).
- `install.sh` — a Bash script that copies the overlay into a target repo,
  backing up any existing files as `~_OLD` first.

Primary users are developers who are new to Claude Code and have existing
repositories to maintain.

Primary goals: ease of adoption, language-agnostic templates, consistent
structure across projects.

---

## Language and Style

- **Bash** — `install.sh` only. Must remain compatible with bash 3.2+ (the
  version macOS ships). Use `while IFS= read -r` loops rather than `mapfile`.
- **Markdown** — all documentation files (`CLAUDE.md`, `CLAUDE_ARCHITECTURE.md`,
  `CLAUDE_STYLE_GUIDE.md`, commands, skills, README, CHANGELOG). Prefer clear
  prose over clever formatting.
- **JSON** — `settings.json` only. Must be strict JSON — no comments, no
  trailing commas. Claude Code does not support JSON5 or JSONC.

There is no build toolchain, no package manager, and no compiled artifacts.

---

## Project-Specific Constraints

### Install Scope

`install.sh` must copy **only** `template/CLAUDE.md` (installed as `CLAUDE.md`
at the target root) and everything under `.claude/`. It must never copy other
root-level files (`README.md`, `LICENSE`, `CHANGELOG.md`, `.gitignore`,
`install.sh` itself) — and never this repo's own root `CLAUDE.md`, which is the
project guide for `claude-overlay` itself.

`template/CLAUDE.md` is the blank, TODO-filled project-guide template that
users receive. Edit it to change what gets installed; edit the root `CLAUDE.md`
to change guidance for working on this repo. The `echo`/`find` block that
drives the copy loop is the enforcement point — keep it scoped.

### First-Session Prompt Lives in Two Places

The prompt users paste into their first Claude session appears both in
`README.md` ("First Session") and as the heredoc printed at the end of
`install.sh`. Change them together so they stay identical.

### README Intentionally Differs from the generating-readme Template

This repo ships `.claude/skills/generating-readme/`, but its own `README.md`
is a distribution guide (what the overlay is, how to install it, what each
file does), not a service README. It deliberately omits the template's System
Overview, Tech Stack, Getting Started, Development, Testing, and Deployment
sections. `/documentation-review` should not flag that as drift.

### CLAUDE_STYLE_GUIDE.md Is Portable

`.claude/CLAUDE_STYLE_GUIDE.md` is shared across projects unchanged. Never add
project-specific content to it. Project-specific conventions belong in `CLAUDE.md`.

### Commands Must Stay Language-Agnostic

Slash commands under `.claude/commands/` must not embed language- or
toolchain-specific details except inside clearly marked `<!-- TODO -->` sections.
The goal is that a developer copying the overlay into any kind of repo gets
useful commands immediately, with TODOs guiding them to fill in what's specific
to their project.

### Backup Naming Convention

The `~_OLD` and `~_OLD_<timestamp>` backup suffixes used by `install.sh` must
stay consistent with the `.gitignore` patterns (`*~_OLD`, `*~_OLD_*`). Both
must be updated together if the convention changes.

### settings.json Must Be Valid JSON

No comments, no trailing commas. Validate with `python3 -m json.tool
.claude/settings.json` before committing changes.

---

## Build, Test, and Document

There is no build step. All files are plain text.

**Manual testing** — run `install.sh` against a scratch target directory and
verify:
- copied files land at the correct relative paths
- existing files are backed up as `~_OLD`
- a second run on the same target produces `~_OLD_<timestamp>` backups
- the first-session prompt is printed after `Done.`
- `CLAUDE.md` in the target matches `template/CLAUDE.md`, and this repo's root
  `CLAUDE.md` and other root-level files are not copied

```bash
mkdir /tmp/test-target
bash install.sh /tmp/test-target
```

**Validate `settings.json`:**

```bash
python3 -m json.tool .claude/settings.json
```

**Documentation** — `README.md` is the primary user-facing doc; `CHANGELOG.md`
tracks version history. Before tagging a release, bump the version in
`README.md`'s title line and add a `CHANGELOG.md` entry.

---

## Review Expectations

When reviewing code:

1. Identify correctness issues.
2. Identify operational risks and backward-compatibility concerns.
3. Identify documentation gaps.
4. Suggest low-risk improvements.

Prioritize and communicate recommendations as described in
`.claude/CLAUDE_STYLE_GUIDE.md` (Review Priorities and Communication Style).
Do not assume a rewrite is desired.
