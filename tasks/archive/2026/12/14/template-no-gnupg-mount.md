# Template: never mount `~/.gnupg` (done 2026-12-14)

`.ai-coding-conventions.personal.template.md` listed `GNUPG_MOUNT` among a project
`Makefile`'s usual host-config mounts. It now names the rule instead: never `~/.gnupg`,
`~/.ssh` or an ssh-agent socket, because no signing key or push credential enters a
container; the maintainer signs and pushes from the host, and agents commit unsigned.

Decision (William Emerison Six <billsix@gmail.com>, 2026-12-14). The six projects that
mounted `~/.gnupg` (geometricalgebra, methodfinder, multivariate-math,
OpenGLSuperBibleV4Code, Programming3DComputerGraphics, pyNuklear) dropped it on their
`no-gnupg-mount` branches the same night; the sandbox did the same in
github.com/billsix/runClaudeInContainer
`tasks/archive/2026/12/14/no-signing-keys-in-containers.md`.

Verification: `tools/format-markdown.sh` with the pinned mdformat passed.
