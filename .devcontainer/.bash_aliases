alias la="ls -A"       # List all entries
alias l="ls -CF"       # List in column format
alias ll="ls -latF"    # List in long format, include dotfiles
alias ld="ls -ld */"   # List in long format, only directories
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias myfzf="fzf --preview-window=right:80% --preview 'batcat --style=numbers --color=always {}'"
alias bat="batcat"