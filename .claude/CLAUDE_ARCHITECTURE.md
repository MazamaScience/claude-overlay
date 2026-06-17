# CLAUDE_ARCHITECTURE.md
# Architecture Notes — <!-- TODO: project name -->

This document is maintained as a reference for human maintainers and as context
for AI assistants working on this codebase. Source code, inline comments, and
human-reviewed release notes remain authoritative.

---

## FOR HUMANS

<!-- TODO: Fill in this section for human maintainers.
     Recommended subsections:

     ### Purpose and Scope
     What does this project do? What does it explicitly not do?

     ### Directory Structure
     A table or list mapping directories/files to their responsibility.

     ### Relationship to Other Systems
     What does this project depend on? What depends on it?
     Are function signatures or data formats a public contract?

     ### Distribution and Installation
     How is this project installed or deployed? Where is the version number
     defined? What controls what gets published or shipped?
-->

---

## FOR AI

The sections below provide architectural context to help AI assistants understand
how this codebase is structured, why it is designed the way it is, and how
changes in one area may affect others.

<!-- TODO: Fill in this section for AI assistants.
     Recommended subsections:

     ### Core Data Conventions
     What are the foundational assumptions every function relies on?
     (Data types, missing-value representation, ordering, units, etc.)
     Mark any that are load-bearing for downstream consumers.

     ### Module Map
     A table of source modules with their exports and roles.
     | Module | Exports | Role |
     |--------|---------|------|

     ### Dependency / Call Graph
     A text diagram or list showing which modules import which.
     Highlight shared foundations that affect many other modules.

     ### Key Design Decisions
     Explain 3–5 non-obvious design choices and why they were made.
     This is the most valuable section — it helps Claude avoid undoing
     deliberate decisions while "improving" code.

     ### Public API Contract
     If this is a library or published package, list what constitutes a
     breaking change. Changing any of these warrants a version bump.

     ### Validation and Error Handling
     A table mapping conditions to behaviors (throw, return empty, return null,
     log warning, etc.) and where each is enforced.

     ### Build and Distribution
     Bundler, build command, output location, what not to hand-edit.

     ### Testing
     Framework, test file location, CI configuration, coverage expectations.

     ### Documentation
     Doc tool, generation command, output location, conventions.

     ### Known Limitations and Future Work
     Honest list of current gaps, edge cases not handled, and TODO items.
     This prevents Claude from "fixing" things that are intentionally deferred.
-->
