---
name: ai-video-shot-plan
description: Convert a locked AI-video script into an executable shot-by-shot plan. Use for shot IDs, scene and beat decomposition, framing, camera position and movement, duration, performance, dialogue and sound placement, transitions, continuity, coverage, and shot-plan QA. Do not use for visual asset generation prompts, storyboard-image prompts, or video-model prompts.
---

# AI Video Shot Plan

Own formal shot-plan deliverables in `03_分镜头脚本/`.

## Load the shot-planning context

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, shot-plan state, targeted handoffs, and relevant open questions.
3. Read the locked script, confirmed format constraints, and only asset facts already locked and needed for continuity.
4. Read `references/source-rule.md` before formal decomposition.

Do not read Prompt drafts to infer missing script facts unless the user explicitly requests reverse diagnosis.

## Build the shot plan

1. Preserve the locked script's events, dialogue, and causal order.
2. Assign stable shot and scene identifiers.
3. Define duration, composition, camera, action, performance, sound or dialogue placement, transition, and continuity information at the granularity required by the source rule.
4. Check total timing, coverage, edit logic, spatial continuity, action continuity, dialogue fidelity, and AI-production feasibility.
5. Write a versioned file such as `03_分镜头脚本/分镜头脚本_v01.md`.
6. Update state and project log only after QA.

Do not write formal storyboard-image or video prompts in this artifact. Create a handoff when downstream Prompt work is requested.

## Handle problems upstream

If a shot cannot be planned without changing story events or dialogue, create a handoff to `script`. If the missing fact is a character, setting, prop, or continuity definition, create a handoff to `asset-plan`. Do not quietly resolve these by inventing canon.

## Lock and hand off

Ask for explicit lock confirmation on the exact version. After lock, update state and create any necessary asset-plan or production-loop handoffs. Suggest a new task only when the shared completion conditions hold.

## Give local help

Explain shot IDs, required input, timing and continuity checks, and the boundary between a shot plan and generation prompts.

