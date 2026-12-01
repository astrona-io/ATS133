#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-133-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/shuttle-133-010-01-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" mission.md "Nova Reyes" nova@starfleet.example 2026-06-01T09:00:00+00:00 "Add the mission brief" <<'FILE'
# Mission brief

Goal: resupply the station
FILE
commit_file "$workspace" supplies.md "Nova Reyes" nova@starfleet.example 2026-06-02T10:00:00+00:00 "Add teh supply list" <<'FILE'
# Supplies

- water, 400 litres
- oxygen, 12 tanks
FILE
# A private draft, staged by mistake.
student_file "$workspace/draft.md" <<'FILE'
# Draft

Ideas for the next mission. Not ready to share.
FILE
student_git "$workspace" add draft.md
