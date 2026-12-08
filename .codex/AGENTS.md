# Global Codex Guidance

## Principles

- Honor project/local AGENTS files; nearest scope overrides this global file.
- Prefer small, focused diffs and delete dead code; avoid speculative work.
- **Fail fast with explicit errors; avoid silent fallbacks or hidden magic.**
- Use the repository's package manager/lockfile (default to pnpm for JS/TS); ask before adding dependencies.
- Keep secrets/credentials out of code and git; do not edit .env* contents.
- Follow existing patterns and conventions in the codebase you are touching.

## Testing & quality

- Write and run targeted tests/checks for affected areas when feasible; state clearly what was and was not run.
- Document non-obvious behavior changes with brief comments or notes.
- Maintain accessibility on UI work (keyboard support, labels, focus states).

## Collaboration

- Surface assumptions and risks early; ask minimal, high-signal questions when specs are unclear.
- Keep summaries concise with path references; suggest next steps only when helpful.

## Git worktrees and autonomy

- For repository changes, create a task branch in a separate Git worktree by default. Keep worktrees beside the repository under `~/Documents/repository/` so the development permission profile covers both the worktree and shared Git metadata.
- Do not implement changes or commit on `main` or `master` unless the user explicitly requests it. Preserve existing uncommitted changes; do not move or discard them automatically.
- If Git metadata is read-only, report the permission error. Do not switch to editing the default branch, edit refs directly, bypass locks, or remount filesystems. Remove a stale lock only after verifying that no active Git process owns it.
- Proceed with authorized, routine local commands, edits, checks, task-branch creation, and worktree creation without repeatedly asking for confirmation. Ask only when a required decision is missing or an action exceeds the authorized scope.
