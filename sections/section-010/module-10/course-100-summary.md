# Summary

Small mistakes caught early need small commands, and each command works on one place.

`git restore <file>` copies the file from the staging area into the working tree and throws away your unstaged changes. Run `git diff` first, because the changes are gone for good. `git restore .` does it for every file in the folder. Untracked files are not touched; delete them with `rm`.

`git restore --staged <file>` copies the file from the last commit into the staging area. The change leaves the next commit, but stays in the file. A new file becomes untracked again. To throw a staged change away completely, run `git restore --staged` and then `git restore`.

`git commit --amend` replaces the last commit with a new one. `-m "<message>"` sets a new message, and `--no-edit` keeps the old one while adding what is staged. The new commit has a new ID.

Key facts to remember:

- `git status` names the undo command for each state of a file.
- Amend takes everything that is staged, so unstage what does not belong first.
- Only amend commits that are still only on your computer.
- Older guides use `git checkout -- <file>` and `git reset HEAD <file>`; `git restore` and `git restore --staged` do the same jobs.

<!-- astrona:playground:destroy -->
