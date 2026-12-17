---
description: Start work on a Linear ticket - read it with its comments, move it to In Progress, then pick the right workflow.
argument-hint: "<ticket id, e.g. TUK-123 or omc-353> [extra instructions]"
---

# Start a ticket

Arguments: $ARGUMENTS

The first argument is the ticket id (any case). Anything after it is extra
instruction from me and outranks the ticket text.

## Gather

In one batch:

- `get_issue` for the ticket, `list_comments` for it, and `get_attachment` /
  `extract_images` for anything attached or embedded (screenshots, mails, docs).
- `git status --short` and `git branch --show-current` in this repo.

Read related tickets it links to (blocked by, duplicates, parent) when they
change what has to be built. If the ticket points at a mail, a Figma frame or a
URL, open it.

## Update Linear

- Move it to **In Progress**, unless it already is.
- Assign it to me if it has no assignee.

## Report, then work

Give a short summary:

- What is asked, in two or three lines, including anything the comments
  changed or added.
- What already exists in the code for it, if anything.
- Open questions that block the work. Ask only these; decide the rest yourself
  and say what you decided.
- If the working tree has uncommitted changes that are not about this ticket,
  say so in one line.

Then carry on with the matching workflow: brainstorming for a feature or
change, systematic-debugging for a bug. Skip brainstorming for a small, fully
specified change (copy, spacing, one setting) and just make it.
