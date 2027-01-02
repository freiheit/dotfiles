# Use the agent that bin/ssh-unlock fills once its key exists, else 1Password's.
# Re-assert after /etc/profile.d/keychain.sh (Fedora keychain RPM) stomps
# SSH_AUTH_SOCK in non-login shells via /etc/bashrc.
OP_AUTH_SOCK=$HOME/.1password/agent.sock
if [[ -e ~/.ssh/unlock/git && -S $XDG_RUNTIME_DIR/ssh-agent.socket ]]; then
   export SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent.socket
elif [[ -S $OP_AUTH_SOCK && -r $OP_AUTH_SOCK && -w $OP_AUTH_SOCK ]]; then
   export SSH_AUTH_SOCK=$OP_AUTH_SOCK
fi
