# Summary

Git has two ways to undo a whole commit.

`git revert <commit>` adds a new commit with the opposite change. The bad commit stays in the history, and the commits after it keep their changes. `--no-edit` keeps the suggested message `Revert "<message>"`. Because nothing is removed, revert is safe for commits that are already shared.

`git reset <commit>` moves the current branch back to the commit you name. `--soft` keeps the changes of the removed commits staged, `--mixed` (the default) keeps them in the working tree but unstaged, and `--hard` throws them away together with every other uncommitted change. Reset is for commits that are only on your computer.

`git status` says "ahead of 'origin/main' by N commits" when N commits are local only. `git log --oneline origin/main` lists the commits the shared branch has.

Key facts to remember:

- Shared commit: revert. Local-only commit: reset.
- `HEAD~1` is the commit before `HEAD`, `HEAD~2` two before.
- When you need both, reset the local commits first, then revert.
- `git reset --hard` loses uncommitted edits for good. Check `git status` first.

<!-- astrona:playground:destroy -->
