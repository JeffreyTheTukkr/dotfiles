---
description: After I've committed, check the commits landed, write the work up on the Linear ticket and move it on. Creates the ticket if there is none.
argument-hint: "[ticket id] [done | review | blocked] [extra notes]"
---

# Close out a ticket

Arguments: $ARGUMENTS

## Find the ticket

Take it from the arguments, else from this conversation, else from the branch
name. If there is none, create one in the team that matches the repo
(`~/code/tukkr/*` → TUK, `~/code/omcbase/*` → OMC), titled after what was
built, and say so in the output. Several tickets in this conversation means
updating each one.

## Check the commits landed

- `git status --short`: if files from this work are still uncommitted, stop and
  list them. Don't update Linear for work that isn't committed.
- `git log --oneline -n 15` and pick the commits that belong to this work.

## Write it up

Add one comment to the ticket. Use the ticket's language (Dutch ticket, Dutch
comment), plain and short, no em-dashes:

- What changed, in a few bullets a non-developer can follow.
- Commits: short hash and subject, one per line.
- How to check it: the URLs from the project doc (local, plus staging or
  production if it's deployed there).
- Anything still to do: manual steps after deploy, known limits, follow-ups.

Skip the parts that are empty. Don't repeat the ticket description.

## Move it

- A status in the arguments wins: `done` → Done, `review` → In Review,
  `blocked` → Blocked.
- Otherwise TUK goes to **Done**. OMC goes to **In Review**, because the client
  still has to see it; use Done for OMC only when I said it's already checked
  on staging or production.

If you found follow-up work, list it and offer to create tickets for it. Don't
create them unasked.

## Output

One line per ticket: id, new status, link. Then the follow-ups, if any.
