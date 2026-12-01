# Recover Commits Lost To A Hard Reset

In the repository `~/beacon-133-010-03-01`, someone ran `git reset --hard HEAD~2`. The commits `Add the battery plan` and `Add the signal schedule` are gone from `main`, and so are their files.

1. Bring both commits back onto `main`.
2. Bring their files back into the folder.

You are done when `astrona submit --watch` shows every check passing. `main` must point at the original `Add the signal schedule` commit, not a new copy of it, and the working tree must be clean.
