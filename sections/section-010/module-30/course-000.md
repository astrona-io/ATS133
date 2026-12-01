# Recover Lost Commits With The Reflog

You ran `git reset --hard` and the newest commits vanished from `git log`. It feels like the work is gone. Usually it is not. Git does not delete a commit when a branch stops pointing at it, and it keeps a private diary of every place `HEAD` and each branch have been. That diary is the reflog.

This module shows how to read the reflog and how to use it to bring lost commits back.

## What you will learn

After this module, you can:

- read the reflog with `git reflog` and name its entries as `HEAD@{n}`;
- find a commit that `git reset --hard` removed from the branch;
- move the branch back to it with `git reset --hard`, and check the result;
- say what the reflog cannot bring back.

## How the module is laid out

**What The Reflog Records** reads the reflog of a repository and explains each entry. **Recover After A Hard Reset** loses two commits on purpose and brings them back. A graded lab follows the last part.

## Before you start

You need `git log --oneline`, `git show` and `git reset` with its three modes from the earlier modules.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `comet` with three commits.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
