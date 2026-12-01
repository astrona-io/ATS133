# Revert A Shared Commit And Reset A Local One

The repository `~/lander-133-010-02-01` tracks the shared repository `origin`. The commit `Change the camera exposure` is already shared and set the wrong exposure. The newest commit, `Add the test photo list`, was never pushed and is not wanted.

1. Remove `Add the test photo list` from `main` and its file from the folder.
2. Undo `Change the camera exposure` without removing any shared commit from the history.

You are done when `astrona submit --watch` shows every check passing. Keep the suggested revert message, leave the working tree clean, and do not push.
