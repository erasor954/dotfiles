if [[ -d "$HOMEBREW_PREFIX/share/zsh-completions" ]]; then
    FPATH="$HOMEBREW_PREFIX/share/zsh-completions:$FPATH"
fi

autoload -Uz compinit
if [ "$(date +'%j')" != "$(stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)" ]; then
    compinit
else
    compinit -C
fi

zstyle ':completion:*:*:(vim|nvim|vi|nano|emacs|cat|less):*' ignored-patterns '*.(class|o|pyc|zwc)' '.DS_Store'
