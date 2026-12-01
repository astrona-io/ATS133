# Starting Environment

The lab VM runs Ubuntu 24.04 with Git 2.43.0. The repository `~/beacon-133-010-03-01` had three commits on `main`: `Set the beacon frequency`, `Add the battery plan` and `Add the signal schedule`. Then `git reset --hard HEAD~2` moved `main` back to the first commit and removed `battery.md` and `schedule.md` from the folder. The repository's reflog still records every move.

Bring the two lost commits and their files back.
