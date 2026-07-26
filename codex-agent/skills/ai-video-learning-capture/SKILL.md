---
name: ai-video-learning-capture
description: Capture reusable learning from a completed AI-video stage or work item without changing the mother workflow. Use to compare intent with outcome, identify failure causes, extract effective practices, distinguish project-specific facts from generalizable candidates, document evidence, and create user-confirmed candidate rules in the project's retrospective area. Do not directly edit mother rules or Skill source.
---

# AI Video Learning Capture

Own candidate learning records in `98_阶段复盘/` of a concrete project.

## Load evidence, not the whole project

1. Read `references/shared-runtime-protocol.md`.
2. Read project instructions, relevant state rows, the exact stage or work-item artifacts being reviewed, outcome evidence, and related log entries.
3. Read `references/source-rule.md` before formal capture.
4. Do not read unrelated stages or archived drafts unless they are necessary evidence for the stated question.

## Capture a candidate

1. Define the reviewed scope and expected result.
2. Record what happened and cite the project evidence.
3. Separate symptom, root cause, attempted fix, observed effect, and remaining uncertainty.
4. Classify the finding as project-specific, tool/model-specific, stage-specific, or potentially general.
5. Draft a candidate rule with trigger, action, exception, evidence strength, and expected benefit.
6. Check whether the candidate contradicts existing project rules or merely duplicates them.
7. Write a versioned candidate file in `98_阶段复盘/` and add it to `候选经验索引.md` with status `draft`.

Do not present one successful sample as a universal rule. Mark weak evidence and suggested future tests.

## Confirm and submit

Ask the user whether the candidate accurately represents the experience. Only after confirmation change its status to `user_confirmed`. A confirmed candidate may be handed to `master-governance`, but this Skill must not modify the mother workspace, root rules, package version, or installed Skills.

## Give local help

Explain evidence requirements, candidate status, and the difference between project notes and a proposed mother rule.

