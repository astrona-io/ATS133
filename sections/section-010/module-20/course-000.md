# Revert Or Reset A Commit

Sometimes a whole commit was a mistake: it broke a setting, added the wrong file, or should never have been made. Git has two ways to undo a commit, and they work in opposite directions.

`git revert` adds a new commit that does the opposite of the bad one. The history moves forward, and the bad commit stays in it. `git reset` moves the branch back to an older commit, so the newer commits are no longer on the branch. Which one to use depends on one question: has anybody else got the commit yet?

## What you will learn

After this module, you can:

- undo a commit with `git revert`, which adds a new commit;
- move a branch back with `git reset`, and choose `--soft`, `--mixed` or `--hard` for what happens to the changes;
- choose between revert and reset for a commit that is shared or only local.

## How the module is laid out

**Revert A Commit** undoes an older commit with a new one. **Reset Moves The Branch** shows the three modes of `git reset` side by side. **Choose Revert Or Reset** turns the difference into a rule you can follow. A graded lab follows the last part.

## Before you start

You need the commands from the earlier modules: `git status`, `git log --oneline`, `git show`, `git restore` and `git restore --staged`. A shared repository is a copy of the project on a server or in another folder that other people also use. `git push` sends commits to it.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `rover` with four commits, and the shared repository `rover-shared.git`, which already has the first three. The fourth commit is only in `rover`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
