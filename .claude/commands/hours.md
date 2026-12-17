---
description: Turn my Claude Code sessions into MicroTrack time entries for a day or range, with Dutch descriptions, and insert them after I approve.
argument-hint: "[YYYY-MM-DD | YYYY-MM-DD YYYY-MM-DD | today | yesterday] [repo filter]"
allowed-tools: Bash(claude-hours:*), Read, Write
---

# Hours

Arguments: $ARGUMENTS

Default range is today. Turn `yesterday` and `today` into dates; two dates are
`--from` and `--to`. Any other word is a `--project` filter.

## Gather

Run `claude-hours --from <date> --to <date> [--project <filter>] --json`. Every
entry is a 5-minute-aligned block of one Claude session (one session is one
task, because `/clear` starts a new one), with the repo and the prompts I typed.

## Map repos to MicroTrack projects

Read `~/.claude/hours-projects.json` (repo → MicroTrack project id). For a repo
that isn't in it, show me the likely candidates from `claude-hours --projects`
and ask once; save my answer to the file. Never guess a project.

## Write the entries

- One line per task, in Dutch, in my style: short and concrete, the thing done
  or the person it's for, no sentence. Examples from my own log: "Feedback
  punten Marcel", "Menu + LP excl montage", "Stroethal livezetten (check klant
  David)", "NGINX config aanpassing Julian", "Toevoegen onderhouds producten".
- Base it on the prompts, not on the repo name. Leave out the tooling
  (commit plans, Linear updates, compacting).
- Merge neighbouring entries of the same project when they are the same task.
  Keep entries at most 2 hours; split longer ones at a 5-minute boundary.
- Don't move, stretch or invent time. Times come from the script.

## Show, then apply

Show a table: date, start to end, duration, project, description; then the
total per project and for the range. Mention blocks that look odd (a 5-minute
entry with only commands, a session that ran past midnight).

After I approve or edit it, write the final list to
`$TMPDIR/claude-hours-apply.json` as
`[{"date", "start", "end", "project_id", "description"}]` and run
`claude-hours --apply $TMPDIR/claude-hours-apply.json`. It backs up the database
first and refuses anything that overlaps an existing entry; report what it says.
