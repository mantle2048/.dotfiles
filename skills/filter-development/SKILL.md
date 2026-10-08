---
name: filter-development
description: Develop and deliver one image filter per repository, from an existing filter-development skeleton through sampling, labeling, validation, runtime integration, reproducible evaluation, and release. Use when starting or resuming such a filter project or deciding its next delivery step.
---

# Filter Development

Support one filter per repository. Carry reusable experience across repositories; keep each filter's decisions and evidence in its own repository. The repository's current contracts and the user's instructions determine the actual workflow.

## Default division of work

The user runs data collection, substantial scoring, training, evaluation, Slurm jobs, viewers/servers, real runtime pipelines, commits/pushes, and uploads. The assistant implements code, prepares concrete commands, performs small local tests and read-only inspections, and checks returned results. This is the user's default preference, not a limitation of the tools; honor an explicit request to change the division for a particular action.

Do not interpret “done” as permission to launch the next job. Inspect its artifacts when accessible, explain the result, then give the next executable command. Distinguish user-reported completion from independently checked evidence. Do not ask the user to reconfirm this division every turn.

Before handing over a command, inspect its current implementation, environment and inputs. Explain what it reads, writes and whether it mutates an existing dataset or external repository. Give one next operation, or a short dependent sequence when useful, rather than an entire unfinished workflow. Use the user's language for discussion; follow the project's language for committed documentation.

## Enter or resume a project

1. Read the repository's AGENTS.md, README and project configuration. Locate its development guide, report card, operator, scoring/evaluation entry points, and release scripts. Do not assume paths, CLI flags or commands from another filter are still valid.
2. Inspect Git status and relevant existing artifacts without printing credentials or dumping image data. Determine the current phase and preserve existing work. Never rerun one-shot initialization because some later artifact is missing.
3. Identify the nearest incomplete dependency of the user's requested outcome. Report briefly: what is established, what remains, and the next concrete action. Do not restart a completed data or labeling phase without a specific reason.
4. Treat the project's current guide as the source for mandated steps. Distinguish documented requirements, user decisions and optional recommendations. If a requirement is unmet, describe the gap rather than silently declaring it optional or adding another unrelated audit.

Read [references/workflow.md](references/workflow.md) when planning a phase or checking completion. Read [references/evaluation.md](references/evaluation.md) for sampling, labeling, thresholds and metric interpretation. Read [references/release.md](references/release.md) for formal runs, runtime agreement, packaging and publication. Read [references/luma-example.md](references/luma-example.md) only when a worked example would help; its numbers are not defaults.

## Preserve boundaries

- Keep generic framework code generic. In compatible skeletons, put final filter logic in its operator module and registration; put filter-specific data/evaluation/reproduction orchestration in the project package. Confirm the current repository contract before editing.
- Reuse the authoritative scoring implementation between evaluation and runtime where supported. Shared code alone does not verify image decoding, resizing, dataflow, persisted fields or runtime verdict integration.
- Separate raw score, decision parameters and output names. Explain any adapter or prefix mapping using the actual implementation. Never infer normalization from a name such as `threshold` or invent a scalar threshold for a range filter.
- Avoid global environment, packaging or lint changes unless needed. Explain the need and follow repository lockfile requirements.
- Prefer the repository's existing viewer, dataset access and identity mechanisms. If blocked, establish the missing capability before building a local fallback. Record how temporary work reconnects to the official workflow.
- Do not accumulate cleanup refactors, bespoke dashboards or additional datasets just because they are possible. Tie each addition to a current evaluation or delivery question.

## Make progress durable

Reuse the report card or an existing development note rather than creating competing status documents. Keep a short record of:

- Label meanings and borderline decisions; score semantics and decision rule.
- Data source identity, sampling plan, splits and frozen dataset revision.
- Selection objective, search domain, chosen parameters and test use history.
- Exact successful commands, evidence paths, code/data revisions and known deviations.
- Current phase and the next command the user should run.

Keep credentials, machine-specific temporary files and bulk artifacts out of Git. Do not copy personal approvers, dates, repository names, tokens or thresholds from the example project. Mark a phase complete from its outputs, not from the existence of a scaffold or a proposed command.
