---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red. The fix is a few commands.

## You reverted first, then reset

The revert sat on top of the local commit, so `git reset --hard HEAD~1` removed the revert:

```sh
git revert --no-edit HEAD~2
git reset --hard HEAD~1
```

```text
HEAD is now at ec757f4 Add the test photo list
```

Nothing is lost: you are back at the starting state. Run the solution steps in their order: reset first, then revert.

## You reset too far

After `git reset --hard HEAD~2` or more, `git status` says your branch is behind `origin/main`. Move the branch back to the shared commit:

```sh
git reset --hard origin/main
```

Then revert `Change the camera exposure` again.

## You reverted the wrong commit

The `exposure-reverted` check needs a revert of `Change the camera exposure` as the newest commit, directly on `Add the backup site`. If the newest commit is a revert of another commit, it is local only, so remove it with `git reset --hard HEAD~1` and revert the right one.

## You changed camera.md by hand

Editing the file and committing gives the right text, but not the revert commit the check looks for. Remove your commit with `git reset --hard HEAD~1` and use `git revert`.
