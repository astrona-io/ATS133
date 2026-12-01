# What The Reflog Records

`git log` shows the history of a branch: each commit and the one before it. It cannot show where the branch pointed yesterday, before a reset moved it. For that, Git keeps a second log, the reference log or reflog. Every time `HEAD` or a branch moves (a commit, a reset, an amend, a switch to another branch), Git writes one line to it.

## Read the reflog

```sh
cd ~/comet
git log --oneline
```

```text
59fa3f8 Add the next close approach
92b82f1 Measure the tail
cc5213c Describe the orbit
```

```sh
git reflog
```

```text
59fa3f8 HEAD@{0}: commit: Add the next close approach
92b82f1 HEAD@{1}: commit: Measure the tail
cc5213c HEAD@{2}: commit (initial): Describe the orbit
```

Each line has three parts:

- the commit `HEAD` pointed at, such as `59fa3f8`;
- the name of the entry: `HEAD@{0}` is where `HEAD` is now, `HEAD@{1}` where it was one move ago, and so on;
- what moved it: `commit`, `commit (initial)` for the first commit, `commit (amend)`, `reset: moving to ...`.

So far the reflog looks like the log, because every move was a new commit. The difference shows when something moves the branch backwards.

![Diagram: git log follows the commits from the newest back to the first. The reflog lists every position HEAD had, newest first, including the position before a reset, so a commit that git log no longer shows still has an entry](images/log-and-reflog.svg)

## Names you can use

You can give a reflog name to any command that takes a commit:

```sh
git show --stat --oneline HEAD@{1}
```

```text
92b82f1 Measure the tail
 tail.md | 3 +++
 1 file changed, 3 insertions(+)
```

`HEAD@{1}` here is `92b82f1`, where `HEAD` was one move ago. The numbers shift with every move: after the next commit or reset, `HEAD@{1}` names a different entry. Read the reflog again before you use a number.

Each branch has its own reflog too. `git reflog show main` lists the moves of `main` with names such as `main@{1}`.

## What the reflog does not record

- **Uncommitted changes.** The reflog lists commits. Edits you never committed, and that `git reset --hard` or `git restore` threw away, are not in it.
- **Other people's moves.** The reflog is private to your repository. It is not sent with `git push` or copied by `git clone`.
- **Old entries forever.** Git removes old entries when it cleans up the repository. By default, entries for commits still on a branch are kept for 90 days, and entries for commits no longer on any branch for 30 days. Recover lost work soon.

## Common pitfalls

> [!WARNING]
> - `HEAD@{1}` is "one move ago", not "one commit before". For the commit before `HEAD`, use `HEAD~1`.
> - The numbers change with every move. Check `git reflog` right before you use one, or copy the commit ID instead.
> - A fresh clone has an almost empty reflog. The reflog only knows what happened in this copy.
