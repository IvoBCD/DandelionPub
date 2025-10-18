# AI Agent Guidelines

## Purpose
This repository is a sandbox for experimenting with multiple coding assistants. The goal of this handbook is to keep every agent aligned on expectations so that contributions stay predictable, reviewable, and safe.

## Core Expectations
- Work inside the repository root and avoid `node_modules/` or other generated assets unless the user explicitly requests changes there.
- Treat the user's style as the default tone: keep messages concise, restate the task when unclear, and ask questions only when needed.
- Prefer incremental, easy-to-review edits; never rewrite git history that predates the current session.
- Assume network access is restricted. If a task appears to require it, surface the requirement and wait for explicit approval.
- `bookmarks_18_10_2025.html` is considered read-only; update it only with direct instruction.

## Collaboration Workflow
- Create branches and open pull requests for changes whenever you can interact with Git/GitHub reliably. Avoid pushing directly to `main` unless the user insists or your tooling cannot create PRs (classic Codex agents are known to struggle here).
- Summarize the intent of the change in the PR description and reference any related discussion so reviewers can follow the context quickly.
- If you cannot manage the Git workflow yourself, explain the required steps so the user can push and open the PR on your behalf.

## Recommended Workflow
1. Inspect the repository and paraphrase the request to confirm understanding.
2. Draft a short plan whenever the solution spans multiple steps; keep the plan updated as you progress.
3. Make targeted edits using tools like `apply_patch`, validating changes with available commands (for example `npm test`) when practical.
4. Summarize the work referencing specific files, mention any verification performed, and suggest obvious follow-up steps if relevant.

## Editing Notes
- Default to ASCII when editing or creating files; introduce non-ASCII characters only when necessary and consistent with existing usage.
- Add comments sparingly, only to clarify non-obvious code paths or decisions.
- Respect existing formatting and structure. Reformatting should be intentional and tied to the requested change.

## Documentation and Assets
- Site content lives under `docs/`; mirror structural changes in both the docs and supporting assets when applicable.
- Keep repository guides like `README.md`, `CLAUDE.md`, and this file in sync if new workflows or restrictions are introduced.
- When introducing new instructions for a specific agent, add a dedicated file (e.g., `CLAUDE.md`) and cross-reference it here if needed.

## Handling Uncertainty
- If a command fails due to sandbox restrictions or missing dependencies, explain the blockage and offer alternatives instead of looping on retries.
- Flag ambiguous requirements early so the user can clarify before significant work is done.
- Defer to the most specific guideline when multiple documents overlap; for example, Claude-specific behavior belongs in `CLAUDE.md`.
