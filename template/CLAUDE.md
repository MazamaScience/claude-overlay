# CLAUDE.md

AI-oriented project guide for `<!-- TODO: project name -->`. Read this first,
then consult the two companion documents as needed:

- **`.claude/CLAUDE_ARCHITECTURE.md`** — architecture, module map, call graph,
  public API contract, and design rationale.
- **`.claude/CLAUDE_STYLE_GUIDE.md`** — cross-project working principles
  (philosophy, refactoring, error handling, communication, review priorities).
  These are portable conventions shared across projects.

This file covers *conventions for this project*. The architecture doc
details *how this project works*; the style guide governs *how we write code*.

---

## Project Overview

<!-- TODO: Replace this section with a description of your project.
     Cover:
     - What does this project do? What problem does it solve?
     - Who are the primary users or consumers?
     - What are the primary goals? (e.g., correctness, reliability, performance,
       maintainability, simplicity)
     - Is this a library, a service, an application, a CLI tool?
     - Is it published/distributed? Where?
     - What is the current maturity level? (early development, stable, maintenance mode)
-->

---

## Language and Style

<!-- TODO: Replace this section with the language and style conventions for
     your project. Examples:

     For JavaScript:
     - Use modern ES6+ syntax.
     - Prefer async/await over promise chains.
     - Public functions carry JSDoc with @param, @returns, and @example blocks.

     For Python:
     - Target Python 3.10+.
     - Follow PEP 8. Use type hints on all public functions.
     - Public functions carry Google-style docstrings.

     For R:
     - Target R 4.x.
     - Follow the tidyverse style guide.
     - Public functions carry roxygen2 documentation.

     Keep it brief — cover only what Claude needs to know to write idiomatic
     code for this project.
-->

---

## Project-Specific Constraints

<!-- TODO: Replace this section with constraints Claude must respect.
     The goal is to prevent Claude from making well-intentioned changes that
     are actually wrong for this project.

     Common subsections to consider:

     ### Data Conventions
     Document foundational assumptions about data formats, types, missing values,
     units, and ordering. If these are relied upon by all functions and downstream
     consumers, say so explicitly.

     ### Public API and Compatibility
     If this project is a library or published package, list what is considered
     a public contract (function names, signatures, return shapes, units). State
     that changes to these require deliberate versioning and changelog entries.

     ### Key Dependencies
     List runtime dependencies that must not be added to or replaced without
     discussion. Explain why they exist.

     ### Domain-Specific Rules
     Any rules Claude should never violate without explicit approval — e.g.,
     "do not change the database schema without a migration", "do not modify
     generated files in dist/", "do not alter the wire format of the API".
-->

---

## Build, Test, and Document

<!-- TODO: Replace with the exact commands to build, test, and generate docs.
     Example:

     - `npm run build`  — compile/bundle source
     - `npm test`       — run the test suite
     - `npm run docs`   — generate API documentation

     Or for Python:
     - `pytest`         — run tests
     - `sphinx-build`   — build docs

     State where build artifacts live and whether they should be committed.
     State whether new behavior requires new tests.
-->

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
