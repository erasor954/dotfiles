# zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

export HOMEBREW_PREFIX="/opt/homebrew"
export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
export HOMEBREW_REPOSITORY="/opt/homebrew"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$HOME/.local/bin:$HOME/bin:$PATH"
export MANPATH="/opt/homebrew/share/man${MANPATH+:$MANPATH}:"
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"

if [ -d ~/.zshrc.d ]; then
    for rc in ~/.zshrc.d/*; do
        if [ -f "$rc" ]; then
            source "$rc"
        fi
    done
fi
# export DSYMUTIL_CACHE_DIR="$HOME/Library/Caches/dSYMs"

# nub node shim
# export PATH="${XDG_DATA_HOME:-$HOME/.local/share}/nub/node-shim:$PATH"

# nub shims
# export PATH="${XDG_DATA_HOME:-$HOME/.local/share}/nub/shims:$PATH"
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
