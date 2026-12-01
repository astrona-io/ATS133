# Undoing Mistakes

Everybody who uses Git makes mistakes: a change that should not have been made, a file staged by accident, a commit message with a typo, a commit that broke something, or a command that seemed to throw work away. Git can undo almost all of them. The hard part is to pick the right command, because each undo command works on a different place: the working tree, the staging area or the history.

This section teaches the undo commands one at a time, and for each one it shows what it changes and what it leaves alone.

- **Restore Files And Amend A Commit** throws away changes you have not committed, takes a file out of the staging area, and fixes the last commit.
- **Revert Or Reset A Commit** undoes a whole commit, either with a new commit that reverses it or by moving the branch back.
- **Recover Lost Commits With The Reflog** finds commits that seem lost after a reset and brings them back.

Three words come back on every page. The **working tree** is the files you see and edit in the project folder. The **staging area** (also called the index) is the list of changes that will go into the next commit. The **history** is the chain of commits, and a **branch** such as `main` is a name that points at the newest commit of that chain.

Each module has a playground to follow along and a graded lab. Take them in order: the later modules use the commands of the earlier ones.
