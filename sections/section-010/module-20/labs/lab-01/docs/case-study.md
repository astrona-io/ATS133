# Starting Environment

The lab VM runs Ubuntu 24.04 with Git 2.43.0. The repository `~/lander-133-010-02-01` is on the branch `main`. Its remote `origin` is a shared repository in `~/shared-133-010-02-01.git` that holds three commits: `Set the landing site`, `Change the camera exposure` and `Add the backup site`. The exposure change set the camera to `1/30 s`; it should be `1/250 s`. On top, one local commit, `Add the test photo list`, was never pushed.

Undo the shared mistake in a way that keeps the shared history, and remove the local commit.
