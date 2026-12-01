# Restore Files And Amend A Commit

Most mistakes are small and are caught early. You edited a file and want the old version back. You staged a file that should not go into the commit. You made a commit and then saw a typo in its message, or a file you forgot. None of these needs a big tool.

This module shows the three commands for small, early mistakes. Each one works on a different place, so the module starts with the place each one changes.

![Diagram: the working tree, the staging area and the last commit, with git restore copying from the staging area to the working tree, git restore --staged copying from the last commit to the staging area, and git commit --amend replacing the last commit](images/three-places.svg)

## What you will learn

After this module, you can:

- throw away changes in the working tree with `git restore <file>`;
- take a file out of the staging area with `git restore --staged <file>`, and keep its changes;
- change the message or the files of the last commit with `git commit --amend`.

## How the module is laid out

**Discard Changes With Restore** brings a file back to its last saved version. **Unstage With Restore Staged** takes a change out of the next commit. **Fix The Last Commit With Amend** replaces the newest commit with a corrected one. A graded lab follows the last part.

## Before you start

You need the commands from the earlier courses: `git status`, `git add`, `git commit`, `git diff` and `git log --oneline`. Staging a file means adding its change to the staging area with `git add`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `shuttle` with two commits. The last commit message has a typo on purpose: you fix it in the third part.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
