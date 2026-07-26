---
name: ai-video-asset-prompt
description: Create and revise model-ready visual prompts for canonical AI-video assets such as characters, environments, props, costumes, vehicles, graphics, and required variants. Use for per-asset prompt work items, identity consistency, reference views, negative constraints, model adaptation, prompt QA, and downstream asset gaps. Do not use for storyboard-frame prompts or video-motion prompts.
---

# AI Video Visual Asset Prompts

Own formal visual-asset Prompt deliverables in `05_视觉资产Prompt/`.

## Load one bounded work item

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, the relevant asset-prompt work-item row, targeted handoff, and open questions.
3. Read only the locked asset-plan entries, visual style rules, and downstream shot requirements needed for this asset.
4. Read the current valid Prompt file for this asset if revising it.
5. Read `references/source-rule.md` before formal Prompt creation.

Do not load every character, scene, or shot when the request concerns one bounded asset.

## Create the asset Prompt

1. Preserve the stable asset ID and confirmed identity traits.
2. Separate invariant identity from requested view, pose, expression, state, setting, or lighting.
3. Include the positive description, composition or view requirements, consistency anchors, exclusions, and model-specific syntax required by the source rule.
4. Keep unsupported story, camera, or motion assumptions out of the Prompt.
5. Check identity consistency, visual specificity, contradictions, ambiguity, downstream usability, and platform constraints.
6. Write a versioned file named by asset or work-item ID in `05_视觉资产Prompt/`.
7. Update the work-item row, affected handoff, state, and project log.

## Route missing inputs

- Missing or contradictory canonical asset definition: hand off to `asset-plan`.
- Request for a storyboard or keyframe Prompt: hand off to `storyboard-prompt`.
- Request for motion, timing, or video-model instructions: hand off to `video-prompt`.

Read downstream requirements to diagnose the need, but do not generate their formal artifacts here unless the user explicitly overrides after the warning.

## Complete work items

Ask for lock confirmation per asset Prompt or explicitly grouped set. Do not declare the whole asset-prompt domain complete merely because one item is locked. Close the incoming handoff when its acceptance criteria are met and record the result path.

## Give local help

Explain required asset inputs, identity anchors, variants, model adaptation, and work-item status. Route system-wide questions to `$ai-video-workflow`.

