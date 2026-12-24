# Document-It

A `document-it` skill that scaffolds, populates, and audits the **Eight-Document Project Architecture** (`AGENTS.md` + 7 core Markdown docs) for new or existing repositories.

## What It Generates

```text
<your-project>/
├── AGENTS.md                 # Root guide linking all 7 docs and verified commands
└── docs/
    ├── PRD.md                # Scope, user journeys, MVP features, acceptance criteria
    ├── DESIGN_SYSTEM.md      # UI tokens, layout, components, loading/error states
    ├── ARCHITECTURE.md       # Stack, interfaces, data flow, system boundaries
    ├── DATABASE.md           # Storage model, entities, schema, ownership, migrations
    ├── SECURITY.md           # Trust boundaries, auth, role matrix, secret names
    ├── CODE_STYLE.md         # Conventions, organization, verified dev commands
    └── TESTING.md            # Test layers, acceptance matrix, release checks
```

## Three Modes

- **Create Mode (New Project):** Interviews you on product scope, users, MVP, stack, data, and constraints, then drafts all 8 documents in strict dependency order (`PRD` -> `DESIGN_SYSTEM` -> `ARCHITECTURE` -> `DATABASE` -> `SECURITY` -> `CODE_STYLE` -> `TESTING` -> `AGENTS.md`).
- **Install Mode (Existing Repo):** Inspects your repository, safely merges with any existing docs (asking before overwriting conflicts), extracts verified facts and real commands, and flags unresolved decisions.
- **Pre-Coding Review Mode:** Reads your existing 8 docs, checks for contradictions or blocking unknowns, and proposes a scoped implementation plan before writing code.

## How It Works

1. **You trigger it on demand:** Say `/document-it` or *"use document-it to document this repo"*. On normal coding prompts, the skill stays dormant.
2. **It inspects and interviews first:** Instead of guessing or inventing stack choices, it reads existing configs (`package.json`, schemas, routes) and asks focused questions for blocking unknowns.
3. **It writes verified, consistent docs:** All 8 documents are drafted in dependency order, cross-checked for contradictions, and saved without touching your application code or deploying anything.

## 1-Command Install

Installs one canonical copy into `~/.agents/skills/document-it` (read natively by `.agents`-compatible coding agents) and creates links for Antigravity, Codex, Claude Code, and Empryo when present.

### Windows (PowerShell)
```powershell
git clone https://github.com/07shb7/Document-It.git "$env:TEMP\Document-It" && & "$env:TEMP\Document-It\install.ps1"
```

### macOS / Linux (Bash)
```bash
git clone https://github.com/07shb7/Document-It.git /tmp/Document-It && bash /tmp/Document-It/install.sh
```

### Uninstall
```powershell
# Windows (from cloned folder)
.\uninstall.ps1
```
```bash
# macOS / Linux (from cloned folder)
bash ./uninstall.sh
```

## Usage Examples

- **New project:** *"Use `/document-it` to create the 8 project docs for my new app: [brief idea]"*
- **Existing repo:** *"Use `/document-it` to inspect this repo and set up the 8 project docs"*
- **Before coding:** *"Use `/document-it` to review our 8 docs and propose a plan for [feature]"*
