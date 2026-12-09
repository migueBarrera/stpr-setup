# stpr-setup

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![OpenCode skill](https://img.shields.io/badge/OpenCode-skill-6E56CF)](https://opencode.ai/docs/skills)
[![Version](https://img.shields.io/badge/skill%20version-1.1.0-3D8361)](.agents/skills/stpr-setup/SKILL.md)

An installable [OpenCode](https://opencode.ai) skill that sets up the complete **STPR** method (**S**keleton · **T**emplate · **P**lan · **R**eview) in any new or existing project, through a guided discovery process.

## What is STPR?

STPR is a working method for AI-assisted development based on one core principle:

> The human decides, the AI executes, verification and review validate.

It uses AI to replicate validated patterns — never to invent architecture from scratch. Four pillars make that possible:

| Pillar | Role |
|---|---|
| **Skeleton** | The stable technical base the AI must not reinvent: project structure, dependencies, build/test commands |
| **Template** | REAL code references from the target repo itself (canonical features) plus the invariant contract |
| **Plan** | Close every important decision BEFORE generating code. Plans live as files, not chat context |
| **Review** | Validate that the result follows plan, template and invariants — AI never validates its own work |

The method enforces itself through a **rule of gold**: if a deviation repeats, you improve the skeleton, template, invariants, plan or checklist — not just the generated code.

## What does this skill do?

The `stpr-setup` skill installs the whole STPR infrastructure in a target project:

1. **Guided discovery** — it asks everything needed (in small batches, with expected-answer examples): project identity, skeleton paths, canonical references, stack invariants, legacy-migration policy, plan location, review gates.
2. **Generates `.stpr/`** adapted to the project's stack:

   ```text
   .stpr/
   ├── README.md                  # how STPR works in this repo
   ├── TECH_DEBT.md               # active technical-debt registry
   ├── template-origin.yml        # canonical code references declared as a document
   ├── plan/                      # proposal templates for changes and new modules
   ├── template/
   │   ├── README.md              # how to use the canonical references
   │   └── STPR_INVARIANTS.md     # the 4-level invariant contract
   └── review/                    # execution review, PR review, revision checklist
   ```

3. **Generates the `/stpr` prompt** (`.github/prompts/stpr.prompt.md`) that drives day-to-day work: `/stpr`, `/stpr plan`, `/stpr plan direct`, `/stpr implement`, `/stpr review`, `/stpr pr` — with manual approval gates between phases.
4. **Validates** that every path and verification command cited in the generated artifacts actually exists in the target repo.

The key idea baked into the skill: **what is portable is the system, not the stack**. It never copies rules from another stack literal — it identifies what plays each role in the target project and adapts.

## Installation

### Option 1 — Global, updateable via git (recommended)

Clone anywhere and register it as a skill source:

```sh
git clone https://github.com/migueBarrera/stpr-setup.git ~/tools/stpr-setup
```

Then add the path to the `skills` array in your global config (`~/.config/opencode/opencode.json`):

```jsonc
{
  "skills": ["~/tools/stpr-setup/.agents/skills"]
}
```

The skill is now available in every project. To update, `git pull` inside the clone.

### Option 2 — Per project, one-liner

From the root of the target project:

```sh
curl -fsSL https://raw.githubusercontent.com/migueBarrera/stpr-setup/main/install.sh | sh
```

This installs `.agents/skills/stpr-setup/` into the project, which OpenCode (and any agent that scans `.agents/skills`) picks up automatically for that repo.

### Option 3 — From a clone or manual copy

```sh
# from a clone of this repo
./install.sh /path/to/target-project

# or simply copy the skill folder
cp -R .agents/skills/stpr-setup /path/to/target-project/.agents/skills/
```

Run `./install.sh --global` to install into `~/.agents/skills/` instead (global compatibility location, no config needed).

## Usage

Once installed, just ask in any OpenCode session inside the target project:

- "Set up STPR in this project"
- "Monta STPR en este proyecto"
- "Port STPR to this stack / audit and complete a partial STPR setup"

You can also invoke it explicitly with `@stpr-setup`.

The skill will run the guided discovery before writing anything to the repo — it never generates files based on assumptions. One of the first questions lets you choose the **output language** (Spanish or English) for the generated artifacts.

## The four invariant levels

`STPR_INVARIANTS.md` organizes non-negotiable rules in four levels, from most to least portable:

1. **STPR general invariants** — near-universal: written plan before code, AI never validates its own output, no verification = not done.
2. **Architecture invariants** — depend on the real architecture (Clean/hexagonal, feature-based frontend, CQRS…): layer boundaries, where business logic lives, what can't import what.
3. **Testing & verification invariants** — which suite covers what, and which verification makes a change "done".
4. **Stack & project invariants** — frameworks, DI, secure storage, naming, line limits, forbidden libraries.

When adapting, translate the intent — never copy the literal text from another stack.

## Repository layout

```text
.
├── .agents/skills/stpr-setup/
│   ├── SKILL.md                 # skill definition and guided procedure
│   └── templates/               # STPR artifact templates copied to target projects
│       ├── stpr-README.md
│       ├── STPR_INVARIANTS.md
│       ├── TECH_DEBT.md
│       ├── template-origin.yml
│       ├── stpr.prompt.md       # template for the /stpr command
│       ├── plan/                # proposal templates
│       └── review/              # review/checklist templates
├── install.sh                   # installer script
├── LICENSE
└── README.md
```

## Compatibility

- **OpenCode V2** — native support: project-level `.agents/skills/` and the global `~/.agents/skills/` and `skills` config array are discovered automatically.
- **Other agents** — the skill follows the `SKILL.md` convention under `.agents/skills/`, so any tool that scans that layout can use it.
- The generated `/stpr` prompt targets GitHub Copilot prompt format (`.github/prompts/`) and works for any agent flow you wire it into.

The skill instructions are currently written in Spanish; the agent follows them regardless of the language you speak in session, and generated artifacts can be in Spanish or English (chosen during discovery).

## Contributing

Issues and PRs are welcome: invariant improvements, new stack adaptations of the templates, or translation of the skill instructions. Keep the portability principle in mind — changes should improve the system, not hardcode one stack's rules.

## License

[MIT](LICENSE)
