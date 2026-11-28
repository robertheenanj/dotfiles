if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first'
  alias ll='eza -lh --git --group-directories-first'
  alias la='eza -lah --git --group-directories-first'
  alias tree='eza --tree'
fi
command -v bat >/dev/null && alias cat='bat --paging=never'
alias ..='cd ..'
alias gs='git status'
alias gl='git log --oneline --graph --decorate -20'
