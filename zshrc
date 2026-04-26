# ── PATH ──────────────────────────────────────────────────────────────────────
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# ── History ───────────────────────────────────────────────────────────────────
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS       # don't record duplicate consecutive entries
setopt HIST_IGNORE_ALL_DUPS   # remove older duplicate entries
setopt HIST_FIND_NO_DUPS      # don't show duplicates when searching
setopt HIST_SAVE_NO_DUPS      # don't save duplicates to file
setopt SHARE_HISTORY          # share history across sessions
setopt HIST_REDUCE_BLANKS     # remove extra blanks before saving
setopt EXTENDED_HISTORY       # save timestamp + duration

# ── Options ───────────────────────────────────────────────────────────────────
setopt AUTO_CD                # type a directory name to cd into it
setopt CORRECT                # suggest corrections for typos
setopt NO_CASE_GLOB           # case-insensitive globbing
setopt GLOB_COMPLETE          # complete globs
setopt EXTENDED_GLOB          # extended glob patterns

# ── Completion ────────────────────────────────────────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # case-insensitive completion
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ── Aliases ───────────────────────────────────────────────────────────────────
# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'

# eza (modern ls)
alias ls='eza --icons'
alias ll='eza -lh --icons --git'
alias la='eza -lah --icons --git'
alias lt='eza --tree --icons -L 2'

# bat (modern cat)
alias cat='bat --paging=never'

# Git shortcuts
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph --decorate'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'

# Misc
alias reload='source ~/.zshrc'
alias zshrc='$EDITOR ~/.zshrc'
alias dotpush='git -C "$HOME/github/dotfiles" add -A && git -C "$HOME/github/dotfiles" commit -m "dotfiles update" && git -C "$HOME/github/dotfiles" push'
alias dotpull='git -C "$HOME/github/dotfiles" pull'
alias path='echo $PATH | tr ":" "\n"'
alias ip='curl -s ifconfig.me'
alias ports='lsof -i -P -n | grep LISTEN'
alias c='clear'

# ── fzf ───────────────────────────────────────────────────────────────────────
source <(fzf --zsh)
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
# Use fd/find for fzf file search (ignores .git, node_modules)
export FZF_DEFAULT_COMMAND='find . -type f -not -path "*/\.git/*" -not -path "*/node_modules/*"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# ── zoxide (smart cd) ─────────────────────────────────────────────────────────
eval "$(zoxide init zsh)"
alias cd='z'

# ── API Keys ──────────────────────────────────────────────────────────────────
[[ -f "$HOME/.secrets" ]] && source "$HOME/.secrets"

# ── Plugins (must be last) ────────────────────────────────────────────────────
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ── Prompt ────────────────────────────────────────────────────────────────────
eval "$(starship init zsh)"
