---
name: document-it
description: >-
  Scaffold, populate, and audit the Eight-Document Architecture Pack (root AGENTS.md plus docs/PRD.md, DESIGN_SYSTEM.md, ARCHITECTURE.md, DATABASE.md, SECURITY.md, CODE_STYLE.md, and TESTING.md) for new or existing projects. Use when the user asks to "document this", "document it", "set up project docs", "create the 8 project documents", or prepare project architecture documentation before coding.
---

# Document-It (Eight-Document Architecture Skill)

Create, install, and validate a consistent **eight-document project foundation** before writing or scaling application code:

```text
<project-root>/
├── AGENTS.md
└── docs/
    ├── PRD.md
    ├── DESIGN_SYSTEM.md
    ├── ARCHITECTURE.md
    ├── DATABASE.md
    ├── SECURITY.md
    ├── CODE_STYLE.md
    └── TESTING.md
```

Blank templates live in `assets/templates/` inside this skill folder. Full background guidance lives in `references/setup-guide.md` (read it only if you need the readiness checklist or pre-coding prompt).

---

## Choose the Right Mode

1. **Create Mode (New / Greenfield Project):** The user has an app idea or empty repo and wants to design and draft all 8 consistent documents before coding.
2. **Install Mode (Existing Repository):** The user already has code and/or partial docs and wants to safely install, merge, and populate the 8 documents from real repository facts.
3. **Pre-Coding Review Mode:** The 8 documents already exist and the user wants a consistency check + implementation plan for a feature before writing code.

---

## Core Non-Negotiable Rules (All Modes)

- **Never invent facts:** Populate documents only with confirmed user decisions and repository-supported facts.
- **Label unknowns and proposals explicitly:** Mark missing decisions as `Unresolved` and suggested defaults as `Proposal (needs approval)`. Never leave a draft masquerading as finalized context.
- **Verify commands:** Record real dev, lint, build, and test commands only after checking the project's actual config/scripts (`package.json`, `Makefile`, `pyproject.toml`, etc.). Otherwise write `Not configured`. Never claim tests passed if they were not run.
- **No secrets:** Never write credentials, tokens, API keys, or private keys into any document (list environment variable names only).
- **Documentation scope only:** Do **not** implement application code, install packages, run production migrations, or deploy as part of a `document-it` task. Stop after saving and summarizing the approved docs.

---

## Mode 1: Create Mode (New Project)

1. **Check workspace:** Inspect the target directory first to make sure you preserve any existing files or instructions.
2. **Gather the brief:** Ask focused questions for any blocking unknowns across:
   - App name, problem, target users, desired outcome
   - MVP features, main user journeys, explicitly excluded features
   - Platform (web / mobile / desktop) and approved tech stack (or undecided)
   - Design direction / references
   - Data model, roles, data ownership, and external integrations
   - Budget, timeline, or compliance constraints
   - Offer concrete proposed options for undecided choices, clearly labeled for approval.
3. **Draft in strict dependency order** using the headings in `assets/templates/`:
   1. `docs/PRD.md` (defines scope, user journeys, feature IDs, and observable acceptance criteria)
   2. `docs/DESIGN_SYSTEM.md` (tokens, layout, components, loading/empty/error states)
   3. `docs/ARCHITECTURE.md` (stack, boundaries, interfaces, data flow)
   4. `docs/DATABASE.md` (entities, schema, ownership, retention, migrations)
   5. `docs/SECURITY.md` (trust boundaries, auth, role matrix, server-side authorization, unauthorized access, secret names)
   6. `docs/CODE_STYLE.md` (conventions, directory layout, verified commands)
   7. `docs/TESTING.md` (test layers, acceptance test matrix linked to PRD feature IDs and security risks)
   8. `AGENTS.md` at the project root (links to all 7 docs, working rules, verified commands)
4. **Cross-document consistency pass:** Before finalizing, audit all 8 files for conflicting scope, naming, stack choices, roles, interfaces, or acceptance criteria. List any remaining unresolved items clearly.

---

## Mode 2: Install Mode (Existing Repository)

1. **Inspect both folders:** Confirm the target project directory and verify all 8 templates exist in `assets/templates/`.
2. **Detect conflicts first:** List any existing `AGENTS.md` or `docs/*.md` files in the project and flag any instruction conflicts.
   - Copy missing template files into the exact relative paths (`AGENTS.md` at project root, 7 files in `docs/`).
   - For files that already exist, **propose a section-level merge** that preserves existing requirements and ask for approval before replacing conflicting content.
   - Preserve all unrelated code, configs, and nested folder instructions.
3. **Inspect the codebase & interview:** Read `package.json`, configs, schemas, routes, and existing READMEs to extract verified facts. Ask the user focused questions only for things the repo does not answer (product purpose, MVP boundaries, design direction, roles, constraints).
4. **Populate & verify:** Fill the 8 documents with confirmed facts and real verified commands. Mark unknowns as `Unresolved` and suggestions as `Proposal`.
5. **Handback summary:** Report created/merged files, remaining unresolved decisions, and any contradictions found. Stop before application implementation.

---

## Mode 3: Pre-Coding Review Mode

When a project already has `AGENTS.md` and `docs/*.md`:
1. Read `AGENTS.md` and all 7 linked files in `docs/`.
2. Summarize the approved MVP, architecture, UI rules, data permissions, coding conventions, and acceptance criteria relevant to the requested feature.
3. Surface any blocking contradictions or unresolved decisions.
4. Propose a small, scoped implementation plan and wait for user approval before writing code.
