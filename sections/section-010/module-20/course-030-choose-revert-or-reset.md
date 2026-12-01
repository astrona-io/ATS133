# Choose Revert Or Reset

Both commands undo a commit, so which one do you use? The answer depends on whether the commit is only on your computer or already in a shared repository.

## Why shared commits need revert

When you push, other people fetch your commits and build on them. Their commits point back to yours by ID. If you then reset your branch and push the shorter history, the shared repository and your teammates disagree about what happened. Git refuses a push that drops commits from the shared branch, and forcing it would remove work other people rely on.

A revert does not remove anything. It adds one commit that everyone can fetch like any other. The history stays the same for everybody, and it also records that the change was undone and when.

## Why local commits can use reset

A commit that nobody else has can be removed without anybody noticing. Reset gives you a clean history, without a mistake and its undo side by side.

## How to tell which is which

`git status` compares your branch with Git's record of the shared one:

```sh
cd ~/rover
git status
```

```text
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

`git log` can show the shared branch as well:

```sh
git log --oneline origin/main
```

```text
485f4ec Add the ice field
7fa4ab8 Raise the top speed
e06b62d Plan the route
```

Commits in this list are shared. `974594a Add debug notes` is not in it, so it is local only.

`origin/main` is updated when you talk to the shared repository, not by itself. A later course on working with others explains how.

## The rule

| The commit is | Use | Result |
| --- | --- | --- |
| Only on your computer | `git reset` | The commit is gone from the branch |
| Already shared | `git revert` | A new commit undoes it; the history is kept |

When you need both, start with the local commits. Here, remove `974594a` first with `git reset --hard HEAD~1`, then revert the shared `7fa4ab8`. If you revert first, the new revert commit sits on top of the local commit, and resetting the local commit then takes the revert with it.

## Common pitfalls

> [!WARNING]
> - "Ahead by N commits" counts the local-only commits. Those are the only ones you may reset.
> - When you are unsure whether a commit is shared, use revert. A revert is never wrong; a reset of a shared commit is.
> - Reset by count (`HEAD~1`) only removes the newest commits. To undo an older commit, use revert.
