# Recover After A Hard Reset

Now lose two commits on purpose and bring them back. The steps are always the same: read the reflog, find the entry from before the mistake, check it, and move the branch back.

## Lose two commits

```sh
cd ~/comet
git reset --hard HEAD~2
```

```text
HEAD is now at cc5213c Describe the orbit
```

```sh
git log --oneline
```

```text
cc5213c Describe the orbit
```

Two commits are gone from the branch, and their changes are gone from the folder: `tail.md` no longer exists, and `orbit.md` lost its last line.

```sh
cat orbit.md
```

```text
# Orbit

Period: 6.4 years
```

## Find the commit in the reflog

```sh
git reflog
```

```text
cc5213c HEAD@{0}: reset: moving to HEAD~2
59fa3f8 HEAD@{1}: commit: Add the next close approach
92b82f1 HEAD@{2}: commit: Measure the tail
cc5213c HEAD@{3}: commit (initial): Describe the orbit
```

The newest entry is the reset. The entry just below it, `HEAD@{1}`, is where `HEAD` was before the reset: `59fa3f8`. Check that it is the commit you want:

```sh
git show --stat --oneline HEAD@{1}
```

```text
59fa3f8 Add the next close approach
 orbit.md | 1 +
 1 file changed, 1 insertion(+)
```

## Move the branch back

`git reset --hard` moved the branch away; `git reset --hard` with the right commit moves it back. Make sure `git status` shows no edits you want to keep, then run:

```sh
git reset --hard HEAD@{1}
```

```text
HEAD is now at 59fa3f8 Add the next close approach
```

```sh
git log --oneline
```

```text
59fa3f8 Add the next close approach
92b82f1 Measure the tail
cc5213c Describe the orbit
```

Both commits are back, because `59fa3f8` still points to `92b82f1` before it. `tail.md` and the last line of `orbit.md` are back in the folder.

The commit ID works just as well and does not shift: `git reset --hard 59fa3f8`.

## The recovery is in the reflog too

```sh
git reflog -3
```

```text
59fa3f8 HEAD@{0}: reset: moving to HEAD@{1}
cc5213c HEAD@{1}: reset: moving to HEAD~2
59fa3f8 HEAD@{2}: commit: Add the next close approach
```

If the recovery itself was a mistake, the reflog has the way back from it as well.

## Common pitfalls

> [!WARNING]
> - Use `--hard` for the recovery when you want the files back as well. `git reset --soft HEAD@{1}` moves the branch but leaves the folder as it is, so `tail.md` stays missing.
> - `git reset --hard` throws away uncommitted edits. Check `git status` before the recovery, not only before the mistake.
> - Edits that were never committed cannot be recovered from the reflog. Commit often.
