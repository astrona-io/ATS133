# Summary

When a branch stops pointing at a commit, Git does not delete the commit at once. The reflog records every position `HEAD` and each branch had, so you can find the commit again.

`git reflog` lists the moves of `HEAD`, newest first. `HEAD@{0}` is where `HEAD` is now, `HEAD@{1}` where it was one move ago. Each line says what moved it: a commit, an amend or a reset. `git reflog show main` lists the moves of one branch.

To recover from `git reset --hard`, read the reflog, find the entry from before the reset, check it with `git show`, and run `git reset --hard <entry or commit ID>`. The branch and the files come back.

Key facts to remember:

- `HEAD@{1}` means one move ago; `HEAD~1` means one commit before.
- The reflog numbers shift with every move; the commit IDs do not.
- The reflog is local, and old entries expire (by default 30 days for commits on no branch).
- Uncommitted edits are not in the reflog and cannot be recovered.

<!-- astrona:playground:destroy -->
