# Unstage A File And Fix The Last Message — Solution

You solve this lab with `git restore --staged` and `git commit --amend`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

The order matters. `git commit --amend` takes everything that is staged into the new commit, so unstage `draft.md` first.

## Step 1: look at the starting state

```sh
cd ~/shuttle-133-010-01-01
git status
```

```text
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	new file:   draft.md

```

```sh
git log --oneline
```

```text
546a7db Add teh supply list
45dd172 Add the mission brief
```

## Step 2: unstage the draft (check `draft-unstaged`)

`git restore --staged` takes a file out of the staging area and leaves the file in the folder as it is:

```sh
git restore --staged draft.md
git status
```

```text
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
	draft.md

nothing added to commit but untracked files present (use "git add" to track)
```

`draft.md` is untracked again: Git sees it but will not commit it. Nothing is staged any more.

## Step 3: fix the message (check `message-fixed`)

`git commit --amend` replaces the last commit with a new one. With nothing staged, only the message changes. `-m` gives the new message:

```sh
git commit --amend -m "Add the supply list"
```

```text
[main 261ebfd] Add the supply list
 Author: Nova Reyes <nova@starfleet.example>
 Date: Tue Jun 2 10:00:00 2026 +0000
 1 file changed, 4 insertions(+)
 create mode 100644 supplies.md
```

Your commit ID differs, because the new commit records the time you made it. The author and the author date stay the same. Check the result:

```sh
git log --oneline
git status --short
```

```text
261ebfd Add the supply list
45dd172 Add the mission brief
?? draft.md
```

Still two commits, the new message on top, and `draft.md` untracked in the folder.

## Step 4: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - Amending before you unstage puts `draft.md` into the commit. See the common mistakes page for the fix.
> - `git restore draft.md` without `--staged` does nothing useful here: it works on the working tree, not on the staging area.
> - `git commit -m` without `--amend` adds a third commit instead of replacing the last one.
