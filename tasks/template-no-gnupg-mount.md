# Template: stop listing `GNUPG_MOUNT` as a host-config mount

**Status:** in progress (overnight batch, authorized by William Emerison Six
<billsix@gmail.com>, 2026-12-14)
**Priority:** 3
**Difficulty:** 1

## BLUF

`.ai-coding-conventions.personal.template.md` lists `GNUPG_MOUNT` among a project
`Makefile`'s usual host-config mounts. Projects no longer mount `~/.gnupg`, so the
template should say never to. Done means the template names the rule and no mount of
`~/.gnupg`, `~/.ssh` or an ssh-agent socket.

## Context

Decision (William Emerison Six <billsix@gmail.com>, 2026-12-14): no signing key and no
push credential enters a container. The six projects that mounted `~/.gnupg` drop it on
their `no-gnupg-mount` branches; the sandbox did the same in
github.com/billsix/runClaudeInContainer
`tasks/archive/2026/12/14/no-signing-keys-in-containers.md`.
