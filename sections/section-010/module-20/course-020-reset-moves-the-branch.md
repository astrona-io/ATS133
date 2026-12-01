# Reset Moves The Branch

Sometimes you want a commit gone, not undone by another commit. You committed debug notes that were never meant for anybody, and you have not shared them. A revert would leave two commits in the history: the mistake and its undo. Moving the branch back removes the commit from the branch as if it was never made.

`git reset <commit>` moves the current branch to the commit you name. The commits after it are no longer on the branch. The option you add decides what happens to their changes.

## Where the branch is now

```sh
cd ~/rover
git log --oneline
```

```text
974594a Add debug notes
485f4ec Add the ice field
7fa4ab8 Raise the top speed
e06b62d Plan the route
```

```sh
git status
```

```text
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

`origin/main` is Git's record of where `main` is in the shared repository. "Ahead by 1 commit" means one commit, `974594a`, is only on your computer. That is the one to remove.

![Diagram: git reset HEAD~1 moves main from the commit Add debug notes back to Add the ice field. With --soft the change of the removed commit stays staged, with --mixed it stays in the working tree but unstaged, with --hard it is gone](images/reset-modes.svg)

## --soft: keep the change staged

```sh
git reset --soft HEAD~1
git log --oneline
```

```text
485f4ec Add the ice field
7fa4ab8 Raise the top speed
e06b62d Plan the route
```

The commit is off the branch. Its change is still staged, ready to commit again:

```sh
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	new file:   debug.md

```

Use `--soft` to redo a commit: change what is staged, then commit again.

To try the next mode, go back to the starting point. `git reset --hard` with the ID of the old commit moves the branch there again:

```sh
git reset --hard 974594a
```

```text
HEAD is now at 974594a Add debug notes
```

## --mixed: keep the change, unstaged

`--mixed` is the default, so `git reset HEAD~1` does the same:

```sh
git reset --mixed HEAD~1
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	debug.md

nothing added to commit but untracked files present (use "git add" to track)
```

The commit is off the branch and the change is out of the staging area. `debug.md` is still in the folder. Use `--mixed` to split a commit or to keep the work without committing it. Go back again:

```sh
git reset --hard 974594a
```

## --hard: throw the change away

First make an edit you have not committed, to see what `--hard` does to it:

```sh
echo "Wheel 4 squeaks too." >> debug.md
git status --short
```

```text
 M debug.md
```

```sh
git reset --hard HEAD~1
```

```text
HEAD is now at 485f4ec Add the ice field
```

```sh
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

The commit, its file and your uncommitted edit are all gone from the folder. The commit can still be found for a while (the last module shows how), but the edit you never committed is lost for good.

## The three modes side by side

| Mode | Branch | Staging area | Working tree |
| --- | --- | --- | --- |
| `--soft` | moved back | keeps the change | keeps the change |
| `--mixed` (default) | moved back | reset to the commit | keeps the change |
| `--hard` | moved back | reset to the commit | reset to the commit |

Bring the playground back to the starting point before the next part:

```sh
git reset --hard 974594a
git status -sb
```

```text
## main...origin/main [ahead 1]
```

## Common pitfalls

> [!WARNING]
> - `git reset --hard` throws away every uncommitted change in the working tree, not only the changes of the removed commit. Run `git status` first.
> - `HEAD~1` counts from where `HEAD` is now. After each reset it points somewhere else.
> - Do not reset a commit that is already in a shared repository. Use `git revert` for that; the next part explains why.
