# Guided Practice: Revert Or Reset A Commit

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds the repository `rover` with four commits. Its remote `origin` is the shared repository `~/rover-shared.git`, which has the first three. The newest commit, `Add debug notes`, is only in `rover`.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/rover
```

## Things to try

1. Run `git status` and `git log --oneline origin/main` to find the commit that is local only.
2. Revert `Raise the top speed` with `git revert --no-edit` and read `speed.md` before and after.
3. Try `git reset --soft`, `--mixed` and `--hard` with `HEAD~1`, and check `git status` after each one.
4. Go back to the starting point after each try with `git reset --hard 974594a`.

## Clean up

`git reset --hard 974594a` brings `rover` back to its starting state. The playground is removed when you finish the module.
