alias gb="git branch -vv"
alias gbclean="git fetch --prune && gb | rg ': gone' | awk '{ print \$1 }' | xargs -I _ git branch -D _"

alias ga="git add"
alias gc="git commit"
alias gp="git_pull_safe" # custom function

alias gsh="git stash"
alias gsl="git stash list"
alias gsp="git stash pop"

alias gl="git log --graph --abbrev-commit --decorate --first-parent"
alias gdiff="git fetch origin && git diff -w origin/master...HEAD | diff-so-fancy"
alias gitconf='git diff --check | awk -F ":" '"'"'{print $1}'"'"' | uniq'
