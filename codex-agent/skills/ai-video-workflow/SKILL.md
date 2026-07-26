---
name: ai-video-workflow
description: Coordinate the modular AI-video workflow in Codex. Use when the user wants to create a project, resume an interrupted project, inspect project state, ask how to use the system, determine the next work domain or Skill, diagnose cross-domain blockers, create a handoff, or decide whether a new Codex task is appropriate. Do not use this orchestrator to author formal creative, script, shot-plan, asset, prompt, or publishing deliverables.
---

# AI Video Workflow Orchestrator

Coordinate the project without replacing the production Skills.

## Load the control context

1. Read `references/shared-runtime-protocol.md`.
2. Determine whether the current workspace is the mother workspace or a concrete project.
3. In a concrete project, read `AGENTS.md` and the relevant parts of `_project_state.md` before advising or writing.
4. Read only the references needed for the selected mode:
   - Initialization: `references/source-project-template.md` and `references/source-general-rules.md`.
   - Resume or routing: `references/source-workflow.md` and `references/source-project-instructions.md`.
   - Onboarding: `references/user-quick-start.md` first; use the other `user-*.md` files only as needed.
   - Architecture or migration questions: `references/source-agent-memo.md` and `references/source-decisions.md`.

Do not load every reference by default.

## Select one mode

### Initialize a project

1. Gather only the project name, available source material, intended output, profile, target root, and whether project-level Git is desired.
2. Show the resolved target directory and configuration.
3. Ask for explicit confirmation to create it.
4. After confirmation, run `scripts/new_project.ps1` with `-Confirmed`. Never add that switch before confirmation.
5. Verify that `AGENTS.md`, `_project_state.md`, `00_项目Brief.md`, the work-domain directories, and `_handoffs/` exist.
6. Help fill the Brief from information the user actually provided. Mark unknown facts as open questions; do not invent them.
7. Update state only after the files exist and are consistent.

If the user only asks how initialization works, explain it without creating anything.

### Resume or diagnose

1. Read project instructions, state, pending handoffs, and only the paths named as current or locked.
2. Report the active facts, unresolved blockers, pending handoffs, and recommended Skill.
3. If state and files disagree, stop routing and present the conflict. Do not silently repair or choose a winner.
4. Repair metadata only after the user confirms which artifact is authoritative when that choice changes project meaning.

### Route work

Route by the formal artifact the user wants changed:

| Requested work | Skill |
|---|---|
| Creative concept and proposal | `$ai-video-creative` |
| Script and dialogue | `$ai-video-script` |
| Shot-by-shot plan | `$ai-video-shot-plan` |
| Asset inventory and continuity bible | `$ai-video-asset-plan` |
| Character, setting, prop, or other visual asset prompts | `$ai-video-asset-prompt` |
| Storyboard or keyframe prompts | `$ai-video-storyboard-prompt` |
| Video-generation prompts and motion continuity | `$ai-video-video-prompt` |
| Delivery and publishing preparation | `$ai-video-publish` |
| Project-stage learning capture | `$ai-video-learning-capture` |
| Mother-rule or Skill maintenance | `$ai-video-master-governance` |

Do not create the target production artifact while routing.

### Create a cross-domain handoff

1. Identify source and target domains.
2. Create the smallest sufficient task from `_handoffs/task-template.md` in `_handoffs/pending/`.
3. List exact allowed input files and an observable acceptance criterion.
4. Update `_handoffs/index.md` and `_project_state.md`.
5. Tell the user which Skill to invoke in a new task in the same project.

Do not copy chat history into a handoff.

### Explain the system

Answer the user's immediate question first. Explain only the relevant part of initialization, task isolation, stage locking, handoffs, recovery, or maintenance. Do not advance project state merely because the user asked for help.

## Control task-switch reminders

Apply the five completion conditions in the shared protocol. For the development chain, suggest a new task only after all five hold. For asset, storyboard, and video Prompt work, route by work item and handoff; do not suggest ending a whole domain after one prompt.

## Keep the orchestrator narrow

- Do not author formal stage deliverables.
- Do not read `_archive/` unless the user requests recovery or comparison.
- Do not assume other Codex tasks share chat history.
- Do not modify mother rules from a concrete project.
- Do not migrate a pinned project merely because newer Skills are installed.

