---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red. The fix is a few commands.

## You amended before you unstaged

`git commit --amend` took the staged `draft.md` into the new commit:

```sh
git show --stat --oneline HEAD
```

```text
b8b7806 Add the supply list
 draft.md    | 3 +++
 supplies.md | 4 ++++
 2 files changed, 7 insertions(+)
```

Take the commit apart again. `git reset --soft HEAD~1` moves the branch back to `Add the mission brief` and keeps both files staged. Then unstage the draft and commit the supply list again:

```sh
git reset --soft HEAD~1
git restore --staged draft.md
git commit -m "Add the supply list"
```

The branch holds two commits again, and `draft.md` is untracked.

## You ran git commit without --amend

The branch now has three commits, and the typo is still in the second one. Move the branch back by one commit with `git reset --soft HEAD~1`, then run `git commit --amend -m "Add the supply list"`. If the extra commit had staged changes, unstage them first.

## The message has a typo again

Run `git commit --amend -m "Add the supply list"` again. Each amend replaces the last commit, so you can repeat it as often as you need.

## draft.md is gone from the folder

The `draft-unstaged` check needs `draft.md` in the folder with its text. A file that was only staged and never committed cannot be restored from the history; write it again with the same text:

```text
# Draft

Ideas for the next mission. Not ready to share.
```
