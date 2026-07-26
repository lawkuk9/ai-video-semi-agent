---
name: ai-video-video-prompt
description: Create and revise model-ready AI video-generation prompts from locked shots, storyboard evidence, and visual assets. Use for shot or segment motion, performance, camera movement, timing, temporal continuity, start/end states, dialogue-aware action, model adaptation, negative constraints, prompt QA, and iterative video-prompt work items. Do not use to invent missing canonical assets or rewrite the formal storyboard and shot plan.
---

# AI Video Generation Prompts

Own formal video Prompt deliverables in `07_视频Prompt/`.

## Load one bounded shot or segment

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, relevant video-prompt work items, targeted handoffs, and blockers.
3. Read the exact locked shot-plan rows, approved storyboard or keyframe evidence, and only the asset definitions needed for the segment.
4. Read the current Prompt version and generation feedback when revising.
5. Read `references/source-rule.md` before formal work. Search within it for the selected model or prompt format instead of loading unrelated variants when possible.

## Create the video Prompt

1. Preserve the shot's story intent, timing, dialogue constraints, spatial facts, and approved visual identity.
2. Describe subject action, performance, environmental motion, camera behavior, temporal progression, start and end states, transitions, and exclusions at the precision required by the source rule.
3. Separate visible action from camera motion and avoid contradictory motion commands.
4. Adapt syntax and length only to the chosen current model; retain a model-neutral master when the source rule requires one.
5. Check timing feasibility, physical causality, action continuity, identity continuity, prop states, dialogue sync implications, and adjacent-shot transitions.
6. Write a versioned file by shot or segment ID in `07_视频Prompt/`.
7. Record generation feedback as evidence, not as a silent change to locked upstream canon.
8. Update work items, handoffs, state, and log after QA.

## Route production feedback

- Missing asset, angle, expression, or state: hand off to `asset-prompt`.
- Missing or incorrect keyframe composition: hand off to `storyboard-prompt`.
- Shot timing, coverage, or camera-plan defect: hand off to `shot-plan`.
- Story or dialogue defect: hand off to `script`.

Do not manufacture the missing formal artifact inside the video Prompt task. The user may explicitly override once, which must be logged.

## Complete work items

Ask for lock confirmation per shot, segment, or explicitly grouped batch. Close only satisfied handoffs. Do not declare the whole video-prompt domain complete after one prompt. Route to publishing only when the agreed production scope and required evidence are complete.

## Give local help

Explain required visual inputs, motion scope, model adaptation, iteration evidence, and cross-domain return paths.

