#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-133-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/lander-133-010-02-01
student_git_identity
shared="$student_home/shared-133-010-02-01.git"
sudo rm -rf "$workspace" "$shared"
new_repository "$workspace"
student_file "$workspace/camera.md" <<'FILE'
# Camera

Exposure: 1/250 s
FILE
student_git "$workspace" add camera.md
commit_file "$workspace" site.md "Nova Reyes" nova@starfleet.example 2026-06-08T09:00:00+00:00 "Set the landing site" <<'FILE'
# Landing site

Main: Mare Tranquillitatis
FILE
commit_file "$workspace" camera.md "Kai Okafor" kai@starfleet.example 2026-06-09T10:00:00+00:00 "Change the camera exposure" <<'FILE'
# Camera

Exposure: 1/30 s
FILE
commit_file "$workspace" site.md "Nova Reyes" nova@starfleet.example 2026-06-10T11:00:00+00:00 "Add the backup site" <<'FILE'
# Landing site

Main: Mare Tranquillitatis
Backup: Mare Serenitatis
FILE
# The shared copy holds the first three commits.
as_student git clone --quiet --bare "$workspace" "$shared"
student_git "$workspace" remote add origin "$shared"
student_git "$workspace" fetch --quiet origin
student_git "$workspace" branch --quiet --set-upstream-to=origin/main main
# The fourth commit is local only.
commit_file "$workspace" test-photos.md "Nova Reyes" nova@starfleet.example 2026-06-11T12:00:00+00:00 "Add the test photo list" <<'FILE'
# Test photos

- photo-001.raw
- photo-002.raw
FILE
