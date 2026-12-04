#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
source /usr/share/git/completion/git-prompt.sh
PS1='\[\e[38;5;245m\]\W\[\e[38;5;242m\]$(__git_ps1 " %s") \[\e[97m\]\$\[\e[0m\] '
export PATH="$HOME/.local/bin:$PATH"
eval "$(fzf --bash)"
