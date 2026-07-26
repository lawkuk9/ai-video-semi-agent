---
name: ai-video-creative
description: Develop an AI-video project from an initial idea or confirmed Brief into a reviewable and lockable creative proposal. Use for theme, audience, format, premise, narrative concept, tone, value proposition, feasibility, creative alternatives, and creative-stage QA. Do not use for writing the formal screenplay, shot plan, asset prompts, storyboard prompts, or video prompts.
---

# AI Video Creative Development

Own formal creative deliverables in `01_创意/`.

## Start with bounded context

1. Read `references/shared-runtime-protocol.md`.
2. Read project `AGENTS.md`, the creative row and open questions in `_project_state.md`, and pending handoffs targeted to `creative`.
3. Read `00_项目Brief.md` and only the source material needed for the current creative question.
4. Read `references/source-rule.md` before drafting or evaluating a formal creative proposal.

If the Brief lacks a decision that materially changes the concept, ask a focused question or mark the work blocked. Do not fill client facts with guesses.

## Develop the creative

1. Distinguish confirmed constraints from exploratory ideas.
2. Clarify audience, platform, target duration, core expression, emotional result, and production limits.
3. Generate alternatives only when a real creative decision remains open; compare them against the same criteria.
4. Develop the selected direction to the completeness required by the source rule.
5. Check narrative feasibility, AI-production feasibility, distinctiveness, consistency, compliance, and downstream usefulness.
6. Write versioned work to `01_创意/`, using a clear name such as `创意方案_v01.md`.
7. Update the creative state, open questions, and project log after the artifact is written.

Do not turn the proposal into a formal screenplay. When the user requests scenes, dialogue, or a screenplay deliverable, create a handoff to `script` unless the user explicitly overrides after the boundary warning.

## Lock and hand off

Before proposing a lock, summarize what is fixed and what remains flexible. Ask for explicit confirmation. After confirmation:

1. Mark the exact creative file version as `locked`.
2. Resolve or retain each open question explicitly.
3. Create any needed handoff to `script`.
4. Update state and log.
5. Suggest a new script task only when all shared completion conditions hold.

## Give local help

Explain the creative stage's inputs, outputs, review criteria, and lock meaning. For full system navigation, route to `$ai-video-workflow`.

