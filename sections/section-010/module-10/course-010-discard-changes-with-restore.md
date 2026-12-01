# Discard Changes With Restore

You changed a file, and the change was a bad idea. You want the file back exactly as it was in the last commit. You could try to undo every edit by hand, but it is easy to miss one. Git already has the old version, so ask Git for it.

The command is `git restore`. It copies a file from the staging area back into the working tree, and so throws away the changes you have not staged.

## See the change first

Move into the repository and look at its history:

```sh
cd ~/shuttle
git log --oneline
```

```text
2058484 Add the crew lsit
ae05030 Add the flight plan
```

Now make a change you will regret. Add two lines to `flight-plan.md`:

```sh
echo "Launch window: 2026-04-10 to 2026-04-14" >> flight-plan.md
echo "Return: never" >> flight-plan.md
git status
```

```text
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   flight-plan.md

no changes added to commit (use "git add" and/or "git commit -a")
```

`git status` already names the undo command: `git restore <file>` "to discard changes in working directory". Before you discard anything, look at what you would lose:

```sh
git diff
```

```text
diff --git a/flight-plan.md b/flight-plan.md
index 831ca44..0f2cf7a 100644
--- a/flight-plan.md
+++ b/flight-plan.md
@@ -1,3 +1,5 @@
 # Flight plan
 
 Destination: Europa
+Launch window: 2026-04-10 to 2026-04-14
+Return: never
```

The two lines with `+` are the changes that will go.

## Restore the file

```sh
git restore flight-plan.md
git status
```

```text
On branch main
nothing to commit, working tree clean
```

`git restore` prints nothing when it works. The file is back to its saved text:

```sh
cat flight-plan.md
```

```text
# Flight plan

Destination: Europa
```

To restore every changed file in the current folder and below it, use a dot: `git restore .`.

## What restore cannot do

`git restore` only knows files that Git tracks. A new file that was never added is untracked, and Git has no saved version of it:

```sh
echo "x" > scratch.txt
git restore scratch.txt
```

```text
error: pathspec 'scratch.txt' did not match any file(s) known to git
```

Delete an untracked file you do not want with `rm scratch.txt`.

## The older command

Older guides and scripts use `git checkout -- <file>` for the same job. You may see it in other people's notes. `git restore` was added to Git to do only this one thing, so this course uses it.

## Common pitfalls

> [!WARNING]
> - `git restore <file>` cannot be undone. The discarded changes were never committed, so Git has no copy of them. Run `git diff` first and read what you are about to lose.
> - `git restore .` restores every changed file in the folder, not only the one you are thinking of.
> - When the file is also staged, `git restore <file>` brings back the staged version, not the committed one. The next part shows how to unstage first.
