# Fix The Last Commit With Amend

You just made a commit, and then you see it: a typo in the message, or a file you forgot to add. You could make a second commit called "Fix typo", but that fills the history with noise. When the commit is still only on your computer, you can replace it with a corrected one.

The option is `--amend` on `git commit`. It does not edit the old commit. It builds a new commit from the old one plus your fix, and moves the branch to the new commit.

## Fix the message

The last commit in `shuttle` has a typo:

```sh
cd ~/shuttle
git log --oneline
```

```text
2058484 Add the crew lsit
ae05030 Add the flight plan
```

Give the commit a new message with `-m`:

```sh
git commit --amend -m "Add the crew list"
```

```text
[main 5bc4987] Add the crew list
 Author: Nova Reyes <nova@starfleet.example>
 Date: Tue Mar 3 10:30:00 2026 +0000
 1 file changed, 4 insertions(+)
 create mode 100644 crew.md
```

```sh
git log --oneline
```

```text
5bc4987 Add the crew list
ae05030 Add the flight plan
```

The message is fixed, and the commit has a new ID. Your ID differs from `5bc4987`, because the new commit records the time you made it. The author and the author date stay the same as in the old commit.

Without `-m`, `git commit --amend` opens your editor with the old message, so you can change it there.

## Add a forgotten file

Amend also takes whatever is staged. Create the checklist you meant to commit with the crew list, stage it, and amend with `--no-edit`, which keeps the message as it is:

```sh
printf '# Checklist\n\n- Check the fuel\n' > checklist.md
git add checklist.md
git commit --amend --no-edit
```

```text
[main 8a300f9] Add the crew list
 Author: Nova Reyes <nova@starfleet.example>
 Date: Tue Mar 3 10:30:00 2026 +0000
 2 files changed, 7 insertions(+)
 create mode 100644 checklist.md
 create mode 100644 crew.md
```

The commit now holds both files:

```sh
git show --stat --oneline HEAD
```

```text
8a300f9 Add the crew list
 checklist.md | 3 +++
 crew.md      | 4 ++++
 2 files changed, 7 insertions(+)
```

`HEAD` means the commit you are on now, here the newest commit of `main`.

## Check the staging area first

Because amend takes everything that is staged, look at `git status` before you amend. A file staged by mistake goes into the amended commit. Unstage it first with `git restore --staged <file>`.

## Only amend local commits

Amend replaces a commit with a new one that has a different ID. When the old commit is only on your computer, nobody notices. When you have already sent it to a shared repository with `git push`, other people may have it too, and their copy no longer matches yours. For a commit that others have, make a new commit instead. The next module shows `git revert`, the safe way to undo a shared commit.

## Undo an amend

The old commit is not deleted at once. Git keeps a log of where `HEAD` has been, called the reflog:

```sh
git reflog -3
```

```text
8a300f9 HEAD@{0}: commit (amend): Add the crew list
5bc4987 HEAD@{1}: commit (amend): Add the crew list
2058484 HEAD@{2}: commit: Add the crew lsit
```

The last module of this course shows how to use it to go back.

## Common pitfalls

> [!WARNING]
> - `git commit --amend` changes the commit ID. Do not amend a commit you have already pushed.
> - Amend takes everything that is staged. Run `git status` first.
> - Put the message in quotes: `-m "Add the crew list"`. Without quotes, the shell splits it into separate words.
