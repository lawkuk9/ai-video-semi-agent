---
name: ai-video-script
description: Write, revise, and quality-check the formal script for an AI-video project from a locked creative proposal. Use for story structure, scene construction, action, dialogue, narration, pacing, character arcs, script versions, and script-stage lock decisions. Do not use for shot-by-shot camera planning or generation prompts.
---

# AI Video Script

Own formal script deliverables in `02_剧本/`.

## Load only script inputs

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, the script state, script-targeted handoffs, and relevant open questions.
3. Read the locked creative proposal, confirmed Brief constraints, and the current valid script draft if one exists.
4. Read `references/source-rule.md` before formal script work.

If no creative direction is locked, distinguish between exploratory script discussion and a formal script. Do not silently treat an unconfirmed idea as locked input.

## Create or revise the script

1. Preserve locked creative intent and explicitly flag any requested change that would alter it.
2. Build the structure, scenes, action, dialogue or narration, rhythm, and emotional progression required by the source rule.
3. Keep dialogue fidelity and user-provided wording constraints exact where marked mandatory.
4. Check duration feasibility, causal logic, character consistency, production feasibility, and alignment with the target format.
5. Write a versioned file such as `02_剧本/剧本_v01.md`.
6. Record assumptions and unresolved questions separately from formal script content.
7. Update state and project log after the artifact is safely written.

Do not add camera-by-camera planning to the formal script merely to anticipate the next stage. Route shot decomposition to `shot-plan`. Route new visual identity or asset specifications to `asset-plan`.

## Handle upstream changes

If a requested script change contradicts locked creative intent, diagnose the impact. Create a handoff to `creative` when the creative decision itself must change. Continue in the script domain only when the change is a script-level implementation choice or the user explicitly approves a cross-domain override.

## Lock and hand off

Ask the user to lock an exact script version only after source-rule QA passes and blocking questions are resolved. Then update the locked artifact, state, log, and any handoff to `shot-plan`. Suggest a new shot-plan task only when all shared completion conditions hold.

## Give local help

Explain script inputs, versioning, QA, and the distinction between script and shot plan. Route broader navigation to `$ai-video-workflow`.

