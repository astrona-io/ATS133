# Guided Practice: Recover Lost Commits With The Reflog

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `comet`, with three commits.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/comet
```

## Things to try

1. Read `git reflog` and compare it with `git log --oneline`.
2. Lose two commits with `git reset --hard HEAD~2`, then read the reflog again.
3. Check the lost commit with `git show --stat --oneline HEAD@{1}` and bring it back with `git reset --hard HEAD@{1}`.
4. Amend the last commit and find the commit it replaced in the reflog.

## Clean up

`git reset --hard 59fa3f8` brings `comet` back to its last commit. The playground is removed when you finish the module.
