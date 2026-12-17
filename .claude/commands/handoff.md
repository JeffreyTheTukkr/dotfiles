---
description: Write a self-contained prompt to continue this work in a fresh session, save it to the project docs and copy it to the clipboard.
argument-hint: "[what the next session should focus on]"
allowed-tools: Bash(git status:*), Bash(git log:*), Bash(git diff:*), Bash(pbcopy:*), Read, Write
---

# Handoff

Focus for the next session (may be empty): $ARGUMENTS

Write the prompt I'll paste into a new session. That session gets the project
doc through the SessionStart hook, so don't repeat what's in it; it has none of
this conversation, so include everything else it needs.

## Contents

- **Goal**: what we're doing and why, in two or three lines. Name the Linear
  tickets.
- **Decisions**: what was decided and the reason, including options I rejected,
  so they don't come back.
- **State**: what's done (commits by short hash), what's uncommitted, what's
  deployed where.
- **Next steps**: numbered, concrete, in order. Mark the ones that need me
  (logins, server access, client answers).
- **Read first**: the paths of plans, runbooks or design docs that matter.
- **How to work**: the workflow to use (for example subagent-driven development
  on a plan file), and checks to run before calling it done.

Write it as instructions to the next session, in the second person. No filler,
no em-dashes. Keep it under about 60 lines; point to files rather than pasting
their content.

## Save and copy

- Write it to `~/.claude/project-docs/<org>-<repo>/handoff.md` (the same folder
  the hook reads), replacing the previous handoff.
- Copy it: `pbcopy < ~/.claude/project-docs/<org>-<repo>/handoff.md`.

## Output

Print the prompt in one fenced block, then one line: the file path and whether
the clipboard copy worked.
