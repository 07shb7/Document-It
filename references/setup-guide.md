# Eight Essential Project Documents

A reusable starter structure providing an eight-document project architecture (`AGENTS.md` plus seven core docs under `docs/`).

## What is included

1. `docs/PRD.md`: scope, user journeys, features, and acceptance criteria.
2. `docs/DESIGN_SYSTEM.md`: UI tokens, layouts, components, and states.
3. `docs/ARCHITECTURE.md`: stack, interfaces, data flow, and boundaries.
4. `AGENTS.md`: instructions for the coding assistant, placed at the project root.
5. `docs/DATABASE.md`: schema, relationships, access rules, and migrations.
6. `docs/SECURITY.md`: identity, permissions, secrets, privacy, and abuse prevention.
7. `docs/CODE_STYLE.md`: conventions, structure, and verified development commands.
8. `docs/TESTING.md`: acceptance tests, risk coverage, and release checks.

Placing `AGENTS.md` at the project root makes it immediately discoverable by coding agents, while keeping detailed domain specifications organized cleanly inside `docs/`.

## Expected project layout

```text
my-project/
  AGENTS.md
  docs/
    PRD.md
    DESIGN_SYSTEM.md
    ARCHITECTURE.md
    DATABASE.md
    SECURITY.md
    CODE_STYLE.md
    TESTING.md
```

## Dependency order when drafting

Draft and align the documents in dependency order:

1. **PRD** first: defines the product, users, MVP boundaries, and observable acceptance criteria.
2. **Design System** next: defines tokens, layout, components, and loading/empty/error states.
3. **Architecture**: connects product scope to stack choices, interfaces, and system boundaries.
4. **Database**: derives entities, schema, ownership, and migrations from the architecture.
5. **Security**: defines trust boundaries, auth, role permissions, and secret names from the data model.
6. **Code Style**: records real conventions, directory layout, and verified dev commands.
7. **Testing**: maps test layers and acceptance checks to PRD feature IDs and security risks.
8. **AGENTS.md** last: links all seven docs together and summarizes working rules and verified commands.

Replace every bracketed placeholder with an approved value or an explicit `Unresolved` item. Label suggested defaults as `Proposal (needs approval)`. Never leave a draft masquerading as finalized context.

## Pre-coding review workflow

Before implementing a feature in a documented repository:

1. Read `AGENTS.md` and the seven files in `docs/` linked by it.
2. Summarize the approved MVP, architecture, UI rules, data permissions, coding conventions, and acceptance criteria relevant to the task.
3. Surface any blocking contradictions or unresolved decisions.
4. Propose a small, scoped implementation plan and wait for approval before writing code.

When requirements change, update the affected documents together so they stay consistent.

## Readiness checklist

- All eight files exist in the intended locations.
- Your actual product and users replace generic placeholders.
- Scope and acceptance criteria agree across all documents.
- Stack choices and commands are verified from actual project configs, or explicitly marked `Unresolved` / `Not configured`.
- Roles, data ownership, and failure states are clearly defined.
- Blocking unknowns are surfaced before implementation starts.
- No secrets, tokens, or private keys appear in any file.
