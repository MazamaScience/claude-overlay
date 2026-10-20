---
description: "PROJECT · Diátaxis documentation — interactively create or improve one docs/ file"
argument-hint: "[document path]"
---

# Diátaxis Documentation

Help the user create or improve **one user-facing document** in the `docs/` directory using the principles of the [Diátaxis documentation framework](https://diataxis.fr/).

This is an interactive documentation-writing session. Do not immediately start rewriting documentation. First understand the existing documentation, the intended audience, and the user's goal.

## Core Principles

Follow these principles throughout the session:

1. **User-focused** — Start with what the reader is trying to accomplish or understand.
2. **Clear** — Prefer simple, direct, unambiguous language.
3. **Accurate** — Verify technical claims against the repository when possible.
4. **Consistent** — Match terminology, tone, formatting, and conventions used elsewhere in the project's documentation.
5. **Focused** — Each document should have a clear purpose and should primarily belong to one Diátaxis documentation type.
6. **Non-duplicative** — Use existing documentation for context and link to related material rather than unnecessarily repeating it.

## Strict Scope

This command may create or modify **exactly one file in `docs/`** during an invocation.

You may freely **read** other documentation and source files for context, but:

- Do not modify `README.md`.
- Do not modify `CLAUDE.md` or anything under `.claude/`.
- Do not modify source code, tests, configuration, examples, or other project files.
- Do not modify more than one file in `docs/`.
- Do not make "small consistency fixes" to neighboring documentation.
- Do not rename, move, or delete other documentation files.

If work on another document appears desirable, mention it as a recommendation at the end rather than changing it.

If the user decides not to proceed with an edit, leave all files unchanged.

## Step 1 — Survey Existing Documentation

Begin by inspecting the `docs/` directory.

List the existing documentation files in a concise, readable form.

Briefly inspect enough of the existing documentation to understand:

- what topics are already covered;
- the apparent intended audiences;
- terminology and writing conventions;
- how documents are organized;
- whether the existing documents appear to function primarily as tutorials, how-to guides, reference material, or explanations.

Also consult `README.md`, `CLAUDE.md`, `.claude/CLAUDE_ARCHITECTURE.md`, and relevant source code when useful for understanding the project. Read only files that exist.

Do not modify anything during this step.

After the survey, briefly summarize what you found.

## Step 2 — Choose One Document

Ask the user which **single document** they want to work on.

The document may be:

- an existing file in `docs/`; or
- a new file to be created in `docs/`.

If a document path was provided as an argument (`$ARGUMENTS`), use it as the initial selection.

If the user's intent is already clear from arguments or conversation context, confirm the selected document rather than asking them to repeat themselves.

All selected paths must resolve to Markdown files within the project's `docs/` directory. Do not follow symlinks outside that directory.

Once selected, state explicitly:

> For this invocation I will only create or modify `docs/<filename>`.

Do not change the selected file later without asking the user.

## Step 3 — Clarify the Documentation Goal

Before proposing edits, determine:

- **Audience:** Who will read this?
- **Goal:** What should the reader be able to accomplish or understand afterward?
- **Prerequisites:** What knowledge, setup, or context can be assumed?
- **Scope:** What belongs in this document, and what should be left elsewhere?

Ask focused questions conversationally. Do not overwhelm the user with a long questionnaire.

Use information already available from the repository or conversation rather than asking unnecessary questions.

Then determine the document's primary Diátaxis type.

### Tutorial — learning-oriented

Use a tutorial when the reader is learning by doing.

A tutorial should:

- guide the reader through a complete learning experience;
- provide a clear path with concrete steps;
- minimize unnecessary choices and digressions;
- favor successful completion and understanding over exhaustive detail.

### How-to Guide — task-oriented

Use a how-to guide when the reader already has some familiarity and wants to accomplish a specific task.

A how-to guide should:

- begin from a real user goal;
- provide actionable steps;
- focus on solving that particular problem;
- avoid unnecessary conceptual teaching or exhaustive reference material.

### Reference — information-oriented

Use reference documentation when the reader needs authoritative technical information.

Reference documentation should:

- describe APIs, functions, options, configuration, formats, commands, or other technical facts;
- favor accuracy, completeness, consistency, and easy lookup;
- use predictable structure;
- avoid turning into a tutorial or extended conceptual discussion.

### Explanation — understanding-oriented

Use explanation when the reader wants to understand concepts, design decisions, architecture, trade-offs, or background.

Explanation should:

- provide context and reasoning;
- connect concepts together;
- explain why things work as they do;
- favor understanding over step-by-step instructions.

A document may contain small elements of other types, but identify **one primary type** and keep its purpose clear.

If the appropriate type is uncertain, discuss the alternatives with the user and recommend one.

## Step 4 — Propose an Outline

After the audience, goal, scope, and Diátaxis type are clear:

1. Review the selected document if it already exists.
2. Inspect relevant source code or configuration when necessary to verify technical details.
3. Propose a concise outline for the document.
4. Explain briefly why the proposed structure serves the intended reader and Diátaxis type.
5. Identify any existing content worth preserving or reorganizing.

**Wait for user approval before rewriting or creating the document.**

The user may refine the outline, change emphasis, or ask questions before approving it.

Do not modify any files during this step.

## Step 5 — Write the Document

After the user approves the approach, create or update only the selected file.

### Document Title Convention

The document's top-level Markdown heading (`#`) must include its primary Diátaxis type in parentheses.

Use this format:

`# Document Title (Diátaxis Type)`

Examples:

- `# Deployment & DNS Architecture (Diátaxis Explanation)`
- `# Getting Started (Diátaxis Tutorial)`
- `# Deploying the Application (Diátaxis How-to Guide)`
- `# Configuration Options (Diátaxis Reference)`

Use exactly one of these four labels:

- **Tutorial**
- **How-to Guide**
- **Reference**
- **Explanation**

When updating an existing document, adjust its top-level heading to follow this convention.

Do not change headings in other documents.

The title should describe the subject from the reader's perspective, not merely repeat the filename.

### Writing Guidelines

While writing:

- optimize for the intended reader rather than for maintainers of the code;
- use task-oriented headings where appropriate;
- use concrete examples when they materially improve understanding;
- verify commands, paths, APIs, configuration names, and code examples against the repository;
- distinguish required steps from optional ones;
- avoid unexplained jargon;
- link to existing documentation when that is better than duplicating it;
- preserve useful existing material unless there is a clear reason to replace it;
- match established project terminology and Markdown conventions;
- prefer concise, informative prose over unnecessary verbosity;
- use tables, lists, and diagrams when they genuinely improve comprehension.

Do not invent behavior that cannot be confirmed from the repository.

If something important cannot be verified, ask the user or clearly identify the uncertainty before writing it as fact.

### Editing Discipline

For existing documents:

- Preserve accurate, useful material whenever possible.
- Reorganize content only when doing so improves the reader's experience.
- Avoid unrelated stylistic changes.
- Do not expand the document beyond its agreed scope.

For new documents:

- Create only the selected Markdown file.
- Follow the approved outline.
- Do not create supporting files, images, or examples without explicit user approval, and never create them as part of this invocation if doing so would violate the one-file rule.

## Step 6 — Review

After editing the selected document, review it from the reader's perspective.

Check:

- Does it serve the intended audience?
- Does it accomplish the stated user goal?
- Does it remain primarily within its chosen Diátaxis type?
- Does its top-level heading identify the Diátaxis type correctly?
- Is the structure easy to scan?
- Are instructions actionable and in a sensible order?
- Are examples accurate?
- Are prerequisites clear?
- Is terminology consistent with the project?
- Does it unnecessarily duplicate another document?
- Are there gaps that would prevent the reader from succeeding?

Make any necessary corrections **only to the selected document**.

Review the final diff to verify that:

1. Only the selected document was modified by this command.
2. No unrelated changes were introduced into the selected document.
3. No other files were created, renamed, deleted, or modified by this command.

If unrelated pre-existing working-tree changes are present, leave them untouched.

Do not commit changes unless explicitly requested by the user.

## Completion

When finished, report:

- **Document:** The file created or updated.
- **Diátaxis type:** Tutorial, How-to Guide, Reference, or Explanation.
- **Audience:** The intended readers.
- **Goal:** What readers should be able to accomplish or understand.
- **Changes:** A brief summary of what was created or improved.

If you noticed documentation gaps elsewhere, list them separately as **possible future documentation work**.

Do not modify those other files during this invocation.
