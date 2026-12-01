# Unstage With Restore Staged

You ran `git add` on two files, but only one of them belongs in the next commit. The other is a private note, a half-finished idea or a file with a password in it. You do not want to delete it. You only want it out of the commit.

This is what `git restore --staged` does. It takes a file out of the staging area and leaves the file and your changes in the working tree.

## Stage too much

Add a line to `crew.md`, create a note, and stage both:

```sh
cd ~/shuttle
echo "- Lee Park, doctor" >> crew.md
echo "temporary" > notes.txt
git add crew.md notes.txt
git status
```

```text
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   crew.md
	new file:   notes.txt

```

Again `git status` names the undo command.

## Unstage one file

```sh
git restore --staged notes.txt
git status
```

```text
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   crew.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	notes.txt

```

`notes.txt` is still in the folder, with its text. It is untracked again, as it was before `git add`. `crew.md` is still staged.

The short form of `git status` shows the same in two columns. The left column is the staging area, the right column the working tree:

```sh
git status --short
```

```text
M  crew.md
?? notes.txt
```

`M` in the left column means the change to `crew.md` is staged. `??` means `notes.txt` is untracked.

## Unstage a changed file

Unstage `crew.md` too, and compare:

```sh
git restore --staged crew.md
git status --short
```

```text
 M crew.md
?? notes.txt
```

The `M` moved to the right column: the change is no longer staged, but it is still in the file. The two `diff` commands prove it. `git diff --staged` shows what is staged, and prints nothing now. `git diff` shows what is changed but not staged:

```sh
git diff
```

```text
diff --git a/crew.md b/crew.md
index 127c90f..b4272b7 100644
--- a/crew.md
+++ b/crew.md
@@ -2,3 +2,4 @@
 
 - Nova Reyes, pilot
 - Kai Okafor, engineer
+- Lee Park, doctor
```

## Clean up

Throw away the line in `crew.md`, delete the note, and check that the repository is clean:

```sh
git restore crew.md
rm notes.txt
git status --short
```

`git status --short` prints nothing when there is nothing to report.

## Unstage, then discard

`git restore --staged` and `git restore` work as a pair:

| Command | Copies from | Into | Your edits in the file |
| --- | --- | --- | --- |
| `git restore --staged <file>` | the last commit | the staging area | kept |
| `git restore <file>` | the staging area | the working tree | thrown away |

To throw away a staged change completely, run both, in this order.

## Common pitfalls

> [!WARNING]
> - `git restore --staged` is safe: it never changes the file in the working tree. `git restore` without `--staged` does, and cannot be undone.
> - Unstaging a new file makes it untracked, not deleted. It stays in the folder until you remove it.
> - Older guides use `git reset HEAD <file>` to unstage. It does the same job; this course uses `git restore --staged`.
