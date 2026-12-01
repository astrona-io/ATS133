# Unstage A File And Fix The Last Message

The repository `~/shuttle-133-010-01-01` has two commits. The last one, `Add teh supply list`, has a typo in its message. A private file, `draft.md`, is staged by mistake.

1. Take `draft.md` out of the staging area. Keep the file and its text in the folder.
2. Change the message of the last commit to `Add the supply list`.

You are done when `astrona submit --watch` shows every check passing. `draft.md` must not end up in any commit, and the branch must still hold exactly two commits.
