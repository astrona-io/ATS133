# Revert A Commit

A commit from last week turns out to be wrong. Other commits came after it, and the team already has all of them. You cannot just delete the bad commit: the commits after it build on it, and your team's copies still have it. What you can do is add a new commit that takes its change back.

That is what `git revert` does. It reads the change of one commit, makes the opposite change, and saves it as a new commit.

## Find the bad commit

Move into the repository and look at the history:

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

The commit `7fa4ab8` raised the top speed of the rover, and the rover turned out to be too fast. Look at its change with `git show`:

```sh
git show --oneline 7fa4ab8
```

```text
7fa4ab8 Raise the top speed
diff --git a/speed.md b/speed.md
index e13e928..cfbc348 100644
--- a/speed.md
+++ b/speed.md
@@ -1,3 +1,3 @@
 # Speed
 
-Top speed: 5 km/h
+Top speed: 9 km/h
```

## Revert it

Give `git revert` the ID of the commit to undo. `--no-edit` keeps the message Git suggests instead of opening your editor:

```sh
git revert --no-edit 7fa4ab8
```

```text
[main 385a422] Revert "Raise the top speed"
 Date: Tue Dec 1 11:45:51 2026 +0000
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Your commit ID and date differ: the new commit records the time you made it.

The history now has five commits. The bad commit is still there, and the new commit on top undoes it:

```sh
git log --oneline
```

```text
385a422 Revert "Raise the top speed"
974594a Add debug notes
485f4ec Add the ice field
7fa4ab8 Raise the top speed
e06b62d Plan the route
```

The new commit holds the opposite change:

```sh
git show --oneline HEAD
```

```text
385a422 Revert "Raise the top speed"
diff --git a/speed.md b/speed.md
index cfbc348..e13e928 100644
--- a/speed.md
+++ b/speed.md
@@ -1,3 +1,3 @@
 # Speed
 
-Top speed: 9 km/h
+Top speed: 5 km/h
```

The commits after the bad one, `485f4ec` and `974594a`, keep their changes. Revert undoes one commit, not everything after it.

## Name a commit without its ID

`HEAD~1` means the commit one step before `HEAD`, `HEAD~2` two steps before, and so on. Before the revert, `7fa4ab8` was `HEAD~2`, so `git revert --no-edit HEAD~2` would have done the same. Count carefully: every new commit moves `HEAD`.

## Undo the revert

A revert is a normal commit, so it can be undone like one. Here it is the newest commit and is only on your computer, so the next part's command takes it off the branch:

```sh
git reset --hard HEAD~1
```

```text
HEAD is now at 974594a Add debug notes
```

The repository is back to four commits. The next part explains this command.

## Common pitfalls

> [!WARNING]
> - Start a revert with a clean working tree. Uncommitted edits to the same files make `git revert` stop with an error. Commit or restore your own edits first.
> - Give the ID of the bad commit, not the commit after it. Check with `git show` first.
> - When later commits changed the same lines, the revert stops with a conflict. A later course on branches and merging shows how to resolve one; for now, `git revert --abort` cancels the revert.
