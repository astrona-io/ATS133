---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red. The reflog has the way back from each of them.

## You used the wrong reflog entry

After a reset to the wrong entry, the reflog has one more line on top, so `HEAD@{1}` now names the entry you just left. Do not guess a number. Read the reflog, find the line `commit: Add the signal schedule` and use its commit ID:

```sh
git reflog
git reset --hard 12d504d
```

## You used --soft or --mixed

`main` points at `Add the signal schedule`, so `commits-recovered` passes, but `battery.md` and `schedule.md` are missing from the folder, and `git status` lists them as deleted. Bring the working tree in line with the commit:

```sh
git reset --hard HEAD
```

## You wrote the files again by hand

New commits have new IDs, so `commits-recovered` stays red. Remove your commits and move to the original one, which the reflog still lists:

```sh
git reset --hard 12d504d
```
