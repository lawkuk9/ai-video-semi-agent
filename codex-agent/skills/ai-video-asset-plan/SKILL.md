---
name: ai-video-asset-plan
description: Plan and maintain the canonical visual asset system for an AI-video project. Use for character, environment, prop, costume, vehicle, creature, graphic, and continuity inventories; stable IDs; required views and states; visual bibles; dependencies; reuse; and asset-plan QA. Do not use for writing model-ready visual asset prompts or storyboard/video prompts.
---

# AI Video Asset Planning

Own formal asset-planning deliverables in `04_资产规划/`.

## Load canonical inputs

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, asset-plan state, targeted handoffs, and relevant open questions.
3. Read the locked script and shot plan sections needed to identify assets and continuity requirements.
4. Read existing locked asset-plan files before assigning or changing IDs.
5. Read `references/source-rule.md` before formal planning.

## Build the asset system

1. Inventory each reusable or continuity-critical character, setting, prop, costume, graphic, and special state.
2. Assign stable IDs and distinguish base identity from scene-specific variants.
3. Record required views, expressions, poses, time states, damage states, lighting dependencies, and reuse relationships as required.
4. Separate confirmed canon from design choices still awaiting approval.
5. Map each asset to the scenes or shots that depend on it.
6. Check completeness, naming stability, contradiction, duplication, and production priority.
7. Write versioned planning files in `04_资产规划/` and update state and log after QA.

Do not write model-ready asset prompts in the planning artifact. Route prompt production to `asset-prompt` after the relevant asset definitions are confirmed.

## Handle changes and continuity

If a new downstream requirement adds a legitimate variant, update the plan without rewriting the base identity. If it changes story canon, route to `script` or `creative`. When an ID or locked definition must change, assess all downstream work items and obtain confirmation before replacing it.

## Lock and hand off

Ask for explicit lock confirmation on the exact asset-plan version or defined subset. Then update state, affected work items, and handoffs to `asset-prompt`, `storyboard-prompt`, or `video-prompt` as needed. Suggest a new task only when the relevant planning scope is complete and the shared conditions hold.

## Give local help

Explain asset IDs, base-versus-variant logic, continuity coverage, and the distinction between asset planning and prompt writing.

