#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-133-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/beacon-133-010-03-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" beacon.md "Nova Reyes" nova@starfleet.example 2026-06-15T09:00:00+00:00 "Set the beacon frequency" <<'FILE'
# Beacon

Frequency: 406 MHz
FILE
commit_file "$workspace" battery.md "Kai Okafor" kai@starfleet.example 2026-06-16T10:00:00+00:00 "Add the battery plan" <<'FILE'
# Battery

Capacity: 48 hours
FILE
commit_file "$workspace" schedule.md "Kai Okafor" kai@starfleet.example 2026-06-17T11:00:00+00:00 "Add the signal schedule" <<'FILE'
# Signal schedule

Every 50 seconds
FILE
# The mistake: a hard reset that drops the two newest commits.
student_git "$workspace" reset --quiet --hard HEAD~2
