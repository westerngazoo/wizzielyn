# wizzielyn

A self-contained **software engineering methodology toolkit**. It carries a
requirement- and spec-driven, test-first, multi-agent SDLC and the tooling to
apply it to any project — without dragging along any one project's content.

The methodology is generic. The only file that changes per project is
`project-specifics.md`.

## What's in here

```
wizzielyn/
├── README.md            this file
├── new-project.sh       wizard — scaffold a brand-new project
├── patch-project.sh     retrofit the methodology onto an existing project
└── template/            the generic SDLC document set (the source of truth)
    ├── CLAUDE.md            engineering constitution (imports project-specifics.md)
    ├── project-specifics.md the ONE per-project file — everything project-specific
    ├── ROADMAP.md           milestones + requirement backlog + status
    ├── requirements/        what the project must do (R-NNNN) — process + template
    ├── specs/               how each feature is built (SPEC-NNNN) — process + template
    └── .claude/agents/      the agent fleet — orchestrator, architect, qa
```

## How the methodology works

Nothing is built without an **accepted requirement** (the WHAT) and an
**accepted spec** (the HOW). Every requirement passes an eight-step loop —
discuss, spec, test plan, code outline, implement, PR, QA sign-off, merge &
track — and tests are always written first (TDD red → green). Decisions are made
collaboratively and recorded; the owner holds final authority. Three subagents
support the loop: the **orchestrator** plans and sequences the backlog, the
**architect** reviews every spec design and every PR, and the **qa** agent (one
run per requirement) derives tests from acceptance criteria and signs off that
the requirement is met.

The full constitution is `template/CLAUDE.md`.

## The generic / specific split

Every file under `template/` is identical across all projects — it is pure
methodology. All project-specific facts (name, owner, repository, language,
toolchain commands, domain notes) live in **`project-specifics.md`**.
`CLAUDE.md` imports that file (`@project-specifics.md`), so adapting the
methodology to a new project means filling in one file — nothing else is
edited.

## Usage

### Create a new project

```sh
./new-project.sh
```

Prompts for a location (default `~/projects`) and a project name, then creates
`<location>/<name>/` with the full methodology document set. The project name is
pre-filled into `project-specifics.md`; the rest is left for you to complete.
It does **not** touch git or GitHub.

### Patch an existing project

```sh
./patch-project.sh /path/to/existing/project
```

Adds any missing methodology files to a project that already exists. **Files
that already exist are never overwritten** — only absent files are added. Safe
to re-run.

## For an agent driving this toolkit

To scaffold a project: run `new-project.sh` (or replicate it — create the
folder, copy `template/.` into it, pre-fill the project name in
`project-specifics.md`). To retrofit an existing project: run
`patch-project.sh`, which guarantees no existing file is overwritten. After
scaffolding, the next action is always to complete `project-specifics.md`, then
begin the requirement loop in `CLAUDE.md` §4. Git and GitHub setup are out of
scope for this toolkit — leave them to the caller.
