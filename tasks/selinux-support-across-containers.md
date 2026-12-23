# Personal template: state the SELinux rule for each kind of container mount

**Status:** proposed — needs go-ahead

**Priority:** 4

**Difficulty:** 2

**Created:** 2026-12-22 (William Emerison Six <billsix@gmail.com>)

**Depends on:** github.com/billsix/runClaudeInContainer
`tasks/selinux-support-across-containers.md` (it settles the rules; do not start
before).

## BLUF

Bring the SELinux statements in `.ai-coding-conventions.personal.template.md` in line
with the rules that task settles. Done means the template states one rule per kind of
mount, points to the reference doc for the reasons, and its conformance checklist asks
about it.

## Context

The template speaks about SELinux in several places, which must end up agreeing:

- **"Dockerfile contract":** no `z`/`Z`/`relabel` option on a `RUN --mount`, because
  Docker rejects it and a plain mount passed on an enforcing host. The first reason
  stands, and Dockerfiles must keep building under Docker (William Emerison Six
  <billsix@gmail.com>, 2026-12-22). The second is incomplete: the test files were
  `container_file_t`, while runCrushInContainer's are `unlabeled_t`, and there the
  maintainer needed `z`. The new rule (William Emerison Six <billsix@gmail.com>,
  2026-12-23): never a literal `z`, but `${BIND_OPTS}` at the end of each bind mount's
  `target=`, set to `,z` by the Makefile for podman only. Text and pitfalls:
  github.com/billsix/runClaudeInContainer
  `tasks/reference/build-time-bind-mounts-for-install-scripts.md`, "SELinux".
- **The Makefile mounts:** "Every bind mount uses `:Z`".
- **"Gate targets that mount the repo must carry its SELinux treatment":** where
  `--security-opt label=disable` goes.
- **The conformance checklist** near the end repeats the first two.

## Plan

- [ ] Update those passages; keep the reasons in the reference doc, not here.
- [ ] Check whether `.ai-coding-conventions.personal.md` needs a line (probably not: it
  is loaded every session, and the template is where the mounts are specified).
- [ ] `tools/format-markdown.sh`.

## Open questions

None.
