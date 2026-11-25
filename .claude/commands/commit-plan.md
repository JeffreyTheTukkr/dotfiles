---
description: Inspect the working tree and propose what to commit, grouped into logical commits with a ready-to-paste command block (also copied to the clipboard). Never commits anything itself.
argument-hint: "[path scope] [hint, e.g. 'one commit' or 'split by feature']"
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Bash(git rev-parse:*), Bash(pbcopy:*), Read, Grep, Glob
---

# Commit plan

Work out what should be committed and with which message. Report only.

Arguments given: $ARGUMENTS

Treat arguments as a scope (paths to limit to) or a hint about granularity
("one commit", "split per package"). No arguments means the whole working tree.

## You never write to git

Do not run `git add`, `git commit`, `git stash`, `git restore`, `git reset`, or
`git push`. The user pastes the block themselves. Read-only git only.

## Gather

Run these first, in one batch:

- `git status --porcelain=v1 -uall`
- `git diff --stat` and `git diff --cached --stat`
- `git log -n 20 --pretty=format:%s`
- `git rev-parse --abbrev-ref HEAD`

Then read the actual hunks per file with `git diff -- <path>` and
`git diff --cached -- <path>`, largest-impact files first. Skip the body of
lockfiles, minified bundles, and generated assets; the stat line is enough for
those. Never paste raw diffs into your answer.

Stop and say so if: the tree is clean, a merge/rebase/cherry-pick is in
progress (`git status` says so), or HEAD is detached.

## Message style comes from the log, not from you

The 20 subjects you just read are the spec. If that repo uses
`type(scope): ...`, follow it. If it uses plain imperative sentences, follow
that. If the log is mixed, follow the most recent 5. Do not impose conventional
commits on a repo that has never used them.

One exception overrides the log: **never abbreviate the type prefix.** Write
`feature:` and `bugfix:`, never `feat:`. Existing `feat:` subjects in the log
are not a licence to write more of them; use the spelled-out word.

Constraints that always apply:

- One line only. Never a body, never a multi-line message.
- Type prefixes are spelled out in full: `feature:`, `bugfix:`, `refactor:`,
  `chore:`. No `style:`, no `feat:`, no other clipped forms.
- Short and descriptive; say what changed, not how clever it was.
- No em-dashes or en-dashes.
- No backticks and no `$` in the message; both shells expand them inside the
  double quotes of the paste block.
- Apostrophes are fine. Double quotes are not; rewrite around them.
- Never put a ticket or issue number in the message (no `OMC-108`, `TUK-12`,
  `#42`, not in parentheses, not as a scope), even when the log or the branch
  name has them.

## Grouping

Group by intent, not by directory. A commit is one reviewable idea: the feature
and its test belong together, an unrelated typo fix does not. Order the groups
so each one leaves the tree buildable if applied in sequence.

Prefer few commits. Split only when a reviewer would genuinely want the
histories apart (e.g. a refactor plus a behaviour change; a dependency bump plus
the code that uses it). Say in one line why each split exists.

Call out anything that should NOT be committed and leave it out of every group:
secrets and `.env*`, build output, `node_modules`/`vendor`, debug leftovers
(`var_dump`, `console.log`, `dd()`, commented-out blocks), stray editor or OS
files, a lockfile changed without its manifest. Grep the diff for these; do not
assume.

## Paste block

Emit one line per commit, valid in both bash and fish (the user's shell is
fish), so no arrays, no `export`, no `$'...'`:

```
git commit -m "<message>" -- <paths>
git add -- <untracked paths> && git commit -m "<message>" -- <paths>
```

Commit by pathspec, not by staging first: `git commit -- <paths>` commits the
working-tree state of exactly those paths and leaves anything else already in
the index for a later group. It takes modified files, deletions (staged or not)
and both sides of a rename, including an old path that `git add` would reject
because `git mv` already staged it. The commit carries every path of the group,
old rename sides included.

Only untracked (`??`) paths need the `git add -- <path>` prefix, since commit
cannot see them; omit the prefix when the group has none. Never `git add` a
path that is gone from the working tree.

Use explicit paths, never `git add .` or `-A`. Quote any path containing a
space. If a file is partially staged (`MM`), say so: committing by path takes
the whole working-tree version, not just the staged hunks.

Then put that block on the clipboard: write it to
`$TMPDIR/claude-commit-plan.txt` with a quoted heredoc and run
`pbcopy < $TMPDIR/claude-commit-plan.txt`. If `pbcopy` fails, say so in one
line and move on; the printed block still stands.

## Output

End with exactly this shape and nothing else. No preamble, no narration of the
commands you ran.

```
3 commits, 11 files, on branch feature/checkout

1. bugfix(checkout): reject expired vouchers before totals run
   src/Checkout/Voucher.php, tests/Unit/VoucherTest.php
   behaviour change, kept apart from the rename below

2. refactor: rename VoucherBag to VoucherCollection
   src/Checkout/VoucherCollection.php, src/Checkout/Cart.php, ...
   pure rename, no behaviour

3. chore(deps): bump vite to 7.1.4
   package.json, pnpm-lock.yaml

git add -- tests/Unit/VoucherTest.php && git commit -m "bugfix(checkout): reject expired vouchers before totals run" -- src/Checkout/Voucher.php tests/Unit/VoucherTest.php
git commit -m "refactor: rename VoucherBag to VoucherCollection" -- src/Checkout/VoucherBag.php src/Checkout/VoucherCollection.php src/Checkout/Cart.php
git commit -m "chore(deps): bump vite to 7.1.4" -- package.json pnpm-lock.yaml

Left out: .env.local (secret), dist/ (build output), src/Cart.php:88 (console.log)
Clipboard: 3 commands copied
```

Keep the command lines unwrapped and contiguous, with a blank line above and
below, so one drag selects the whole block. If a group has more than four
files, list three in the summary and end with `...`; the paste line still
carries every path.
