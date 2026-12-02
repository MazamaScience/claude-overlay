# Changelog

All notable changes to this project are documented here.

## Unreleased

- Added `/quiz` slash command — a 5-question interactive quiz that tests the
  user's mental model of the current codebase (purpose, assumptions,
  configuration, data flow, failure modes).
- Added `/diataxis-docs` slash command — an interactive session for creating
  or improving one file in `docs/` using the Diátaxis documentation framework
  (tutorial, how-to guide, reference, or explanation).
- Filled in `CLAUDE.md` with project-specific content for `claude-overlay`
  itself, replacing the empty TODO template sections.

## 0.1.0 — 2026-08-13

- Added the `generating-readme` skill (`.claude/skills/generating-readme/`)
  with a generic, ready-to-use README template, and wired a README-drift
  check into `/documentation-review`.
- Added a "Development → Ending a Work Session" section to the README
  template, documenting the `/documentation-review` → `/wrap-up` →
  `/pre-publish` session-end workflow as fixed, mandatory content.
- Added `install.sh` to copy overlay files into a target repository, backing
  up any existing files as `~_OLD` first.
- Added a MIT `LICENSE`.
- Added `.gitignore` for OS/editor cruft and installer backup files.
- Added `CHANGELOG.md`.
- **Fixed:** `install.sh`'s file-selection logic previously matched any
  `.md` file in the repo except `README.md`, so a future root-level file
  (e.g. `CHANGELOG.md`) would have been silently installed into every
  target repo. Now scoped strictly to `CLAUDE.md` and everything under
  `.claude/`.
- Documented in `README.md` which slash commands are ready to use
  immediately versus which need TODO customization, and added installation
  prerequisites.

## 0.0.1 — 2026-06-17

- Initial check-in of the claude-overlay templates: `CLAUDE.md`,
  `.claude/CLAUDE_ARCHITECTURE.md`, `.claude/CLAUDE_STYLE_GUIDE.md`,
  `.claude/settings.json`, and the slash commands under `.claude/commands/`.
