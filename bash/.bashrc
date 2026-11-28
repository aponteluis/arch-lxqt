#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='\[\e[38;5;245m\]\W \[\e[97m\]\$\[\e[0m\] '
export PATH="$HOME/.local/bin:$PATH"
