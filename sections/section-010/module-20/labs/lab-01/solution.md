# Revert A Shared Commit And Reset A Local One — Solution

You solve this lab with `git reset --hard` for the local commit and `git revert` for the shared one. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

The order matters. Reset the local commit first. A revert made first would sit on top of the local commit, and resetting by one commit would then remove the revert instead.

## Step 1: look at the starting state

```sh
cd ~/lander-133-010-02-01
git status
```

```text
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

```sh
git log --oneline
git log --oneline origin/main
```

```text
ec757f4 Add the test photo list
8fcaa1c Add the backup site
df7cdb8 Change the camera exposure
fc5ed0c Set the landing site
8fcaa1c Add the backup site
df7cdb8 Change the camera exposure
fc5ed0c Set the landing site
```

`ec757f4` is the one commit that `origin/main` does not have: it is local only. `df7cdb8` is shared.

```sh
cat camera.md
```

```text
# Camera

Exposure: 1/30 s
```

## Step 2: remove the local commit (check `local-commit-removed`)

The working tree is clean, so `--hard` loses nothing but the unwanted commit and its file:

```sh
git reset --hard HEAD~1
```

```text
HEAD is now at 8fcaa1c Add the backup site
```

```sh
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

`test-photos.md` is gone from the folder, and the branch matches the shared one again.

## Step 3: revert the shared commit (check `exposure-reverted`)

`HEAD~1` is now `df7cdb8 Change the camera exposure`. You can also use the commit ID. `--no-edit` keeps the suggested message:

```sh
git revert --no-edit HEAD~1
```

```text
[main de75e61] Revert "Change the camera exposure"
 Date: Tue Dec 1 11:53:52 2026 +0000
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Your commit ID and date differ. Check the result:

```sh
git log --oneline
cat camera.md
```

```text
de75e61 Revert "Change the camera exposure"
8fcaa1c Add the backup site
df7cdb8 Change the camera exposure
fc5ed0c Set the landing site
# Camera

Exposure: 1/250 s
```

The shared commits are all still there, and the exposure is back at `1/250 s`. The revert is a new local commit, ready to be shared:

```sh
git status -sb
```

```text
## main...origin/main [ahead 1]
```

## Step 4: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git reset --hard HEAD~2` also removes the shared commit `Add the backup site`. Reset only the commits that are ahead of `origin/main`.
> - Without `--no-edit`, `git revert` opens the editor for the message. Save and close it to keep the suggested message.
> - Reverting first and resetting second removes the revert, not the local commit. See the common mistakes page.
