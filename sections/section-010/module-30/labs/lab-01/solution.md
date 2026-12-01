# Recover Commits Lost To A Hard Reset — Solution

You solve this lab with `git reflog` and `git reset --hard`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

```sh
cd ~/beacon-133-010-03-01
git log --oneline
ls
```

```text
308cbf8 Set the beacon frequency
beacon.md
```

Only the first commit and its file are left.

## Step 2: find the lost commit in the reflog

```sh
git reflog
```

```text
308cbf8 HEAD@{0}: reset: moving to HEAD~2
12d504d HEAD@{1}: commit: Add the signal schedule
7fd869b HEAD@{2}: commit: Add the battery plan
308cbf8 HEAD@{3}: commit (initial): Set the beacon frequency
```

The newest entry is the reset. Just below it, `HEAD@{1}` is where the branch was before: `12d504d Add the signal schedule`. Check it:

```sh
git show --stat --oneline HEAD@{1}
```

```text
12d504d Add the signal schedule
 schedule.md | 3 +++
 1 file changed, 3 insertions(+)
```

## Step 3: move the branch back (checks `commits-recovered` and `files-restored`)

`--hard` moves the branch and brings the files back in the same step:

```sh
git reset --hard HEAD@{1}
```

```text
HEAD is now at 12d504d Add the signal schedule
```

The commit ID works as well: `git reset --hard 12d504d`. Check the result:

```sh
git log --oneline
ls
git status
```

```text
12d504d Add the signal schedule
7fd869b Add the battery plan
308cbf8 Set the beacon frequency
battery.md
beacon.md
schedule.md
On branch main
nothing to commit, working tree clean
```

Both checks pass with this one command.

## Step 4: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - Read `git reflog` again before you use a `HEAD@{n}` name. Every reset adds an entry, so the numbers shift.
> - `git reset --soft HEAD@{1}` moves the branch but leaves the files missing from the folder, so `files-restored` stays red.
> - Writing the files again and committing them makes new commits with new IDs. The `commits-recovered` check needs the original commit back.
