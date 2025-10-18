# Working with Claude

## Overview
This repository is intentionally lightweight and primarily serves as a test bed for AI coding agents. Use this document as the single source of truth when operating Claude in the project.

## Ground Rules
- Stay within the repository root; avoid modifying files under `node_modules` or external paths.
- Announce planned work before making edits and keep responses concise, mirroring the user's tone.
- Prefer incremental commits with clear messages; never rewrite history on shared branches.
- Skip running commands that require network access or administrative privileges unless the user explicitly approves.

## Preferred Workflow
1. Inspect the repo and restate the task in your own words.
2. Outline a short plan when the work spans multiple steps, updating it as tasks complete.
3. Make atomic edits, validating with `npm test` or other relevant checks when available.
4. Summarize the change, referencing touched files and suggesting next actions such as running tests or reviewing diffs.

## Additional Notes
- Sensitive files like exported bookmarks should remain read-only unless the user instructs otherwise.
- If the sandbox blocks a required command, request guidance instead of looping on failures.
