#!/bin/sh
# chezmoi (renameio) stages writes in $TMPDIR when it shares a filesystem with
# the target and renames them in, so files keep tmp_t and sshd_t cannot read
# authorized_keys. Locked root out of freiheit-bots-el10 (2026-12-13).
# Failure is ignored: distrobox containers see SELinux but cannot relabel.
[ -d "$HOME/.ssh" ] || exit 0
command -v selinuxenabled >/dev/null 2>&1 && selinuxenabled || exit 0
restorecon -R "$HOME/.ssh" 2>/dev/null || true
