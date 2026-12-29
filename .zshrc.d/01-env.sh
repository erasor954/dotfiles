# 01-env.sh: Environment Variables
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$HOME/.config/emacs/bin:$PATH"

export PS1="%n@%m:%~\$ "
export MANPAGER="nvim +Man!"

export EDITOR="nvim"
export VISUAL="nvim"

if [ -n "$GHOSTTY_RESOURCES_DIR" ] && [ -f "$1" -o -d "$1" ]; then
    nvim "$1"
fi
