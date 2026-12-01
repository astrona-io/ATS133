# Guided Practice: Restore Files And Amend A Commit

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `shuttle`, with two commits. The message of the last one, `Add the crew lsit`, has a typo.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/shuttle
```

## Things to try

1. Change a tracked file, look at `git diff`, then throw the change away with `git restore`.
2. Stage a change with `git add` and take it back out with `git restore --staged`. Check each step with `git status`.
3. Fix the typo in the last message with `git commit --amend -m`, and compare the commit ID before and after.
4. Stage a forgotten file and add it to the last commit with `git commit --amend --no-edit`.

## Clean up

Nothing needs cleaning up. The playground is removed when you finish the module.
