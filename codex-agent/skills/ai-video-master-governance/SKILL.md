---
name: ai-video-master-governance
description: Govern and release the mother AI-video workflow in its dedicated source workspace. Use to review project learning candidates, assess generalizability and conflicts, plan rule or Skill changes, edit approved mother rules and Codex conversion files, update versions and logs, validate the 11-Skill package, install a tested release, and plan explicit project migrations. Do not use for ordinary production inside a concrete video project.
---

# AI Video Master Governance

Run only in the mother workspace containing root rule Markdown files and `codex-agent/`.

## Establish governance context

1. Read the mother workspace `AGENTS.md`.
2. Read `references/shared-runtime-protocol.md`, `references/source-review-rule.md`, `references/source-update-log.md`, and `references/source-decisions.md`.
3. Read only the candidate records, affected source rules, affected Skill files, and tests needed for the proposed change.
4. Never treat an installed Skill copy as the source of truth.

## Review before editing

1. State the candidate problem, evidence, proposed rule, affected domains, and expected benefit.
2. Test whether it is general, profile-specific, model-specific, or project-specific.
3. Check conflicts, duplication, backward compatibility, context cost, and impact on task boundaries.
4. Recommend one of: reject, retain as project guidance, request more evidence, adopt narrowly, or adopt generally.
5. Show the exact source files and version impact.
6. Obtain explicit user confirmation before modifying mother rules, Skill source, package version, or migration rules.

## Implement an approved change

1. Edit the root business-rule source when business semantics change.
2. Edit `codex-agent/` when Codex routing, protocols, templates, scripts, or Skill instructions change.
3. Keep `SKILL.md` concise and move long detail into references.
4. Update `99_母版更新日志.md`, `codex-agent/VERSION`, and any decision or migration record required by the approved scope.
5. Run the package build, official Skill validation, structural tests, and relevant scenario tests.
6. Report failures and iterate; do not install a release that has not passed.
7. Install the tested source package using the installer. Do not patch the installed copy by hand.

## Migrate projects explicitly

For a pinned project, compare current and target versions, list affected artifacts and state fields, define backup and rollback, and obtain explicit confirmation. Record the migration in the project before changing its `workflow_version`. Never auto-migrate all projects after a Skill update.

## Keep governance isolated

Do not perform ordinary creative, script, shot, asset, Prompt, or publishing work in this task. Do not include customer-sensitive project content in external research or test fixtures.

