# Recover Lost Commits With The Reflog Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image), which
ships git 2.43.0. The image reference is set once, in `config.yaml`.
`bootstrap/setup.sh` runs inside the VM as the `astrona` user. It sets
student's Git identity and creates `/home/student/comet` with three commits,
`cc5213c Describe the orbit`, `92b82f1 Measure the tail` and
`59fa3f8 Add the next close approach`, with fixed authors and dates, so the
commit IDs and the reflog match the module pages. The helper functions of
`scripts/ci/lab-files/vm-helpers.sh` are inlined, because astrona copies only
this file into the VM.

The learner logs in as `student` with
`astrona ssh astro-ats-133-playground-010-03`. `validate.sh` only checks that
the example repository is in place; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with git 2.43.0
in an Ubuntu 24.04 container built the same way.
