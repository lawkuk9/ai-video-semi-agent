---
name: ai-video-storyboard-prompt
description: Create and revise storyboard-image or keyframe prompts for an AI-video project from locked shots and visual assets. Use for shot-specific composition, staging, camera viewpoint, character and prop placement, key moments, continuity between frames, image-model adaptation, prompt QA, and storyboard work-item management. Do not use for motion or video-generation prompts.
---

# AI Video Storyboard Prompts

Own formal storyboard and keyframe Prompt deliverables in `06_分镜图Prompt/`.

## Load one scene or shot range

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, relevant storyboard work items, targeted handoffs, and blocking questions.
3. Read the locked shot-plan rows and only the asset definitions or approved visual prompts needed for those shots.
4. Read the current storyboard Prompt file when revising.
5. Read `references/source-rule.md` before formal work.

## Create storyboard Prompts

1. Preserve shot IDs, story action, dialogue context, and locked continuity facts.
2. Translate each selected moment into a clear static composition with subject placement, spatial relationships, viewpoint, lens or framing intent, lighting, expression, pose, and visible props as required by the source rule.
3. Distinguish a single keyframe from start/end or multi-frame coverage.
4. Carry stable identity and environment anchors without copying irrelevant asset detail.
5. Check left-right continuity, eye lines, screen direction, scale, wardrobe, prop state, lighting progression, and shot-to-shot readability.
6. Write versioned output by scene, segment, or shot IDs in `06_分镜图Prompt/`.
7. Update work items, handoffs, state, and log after QA.

## Route cross-domain needs

- Missing canonical visual asset or required view: hand off to `asset-prompt` or `asset-plan` as appropriate.
- Broken shot logic or missing shot: hand off to `shot-plan`.
- Motion, timing, transition, or video-model instruction: hand off to `video-prompt`.

Do not solve missing assets by changing identity inside a storyboard Prompt.

## Complete work items

Ask for explicit lock confirmation for the scene or shot range. Close only the handoffs actually satisfied. Do not treat one locked storyboard range as completion of all storyboard work.

## Give local help

Explain required shot inputs, static-frame scope, continuity checks, and why motion instructions belong to the video-prompt domain.

