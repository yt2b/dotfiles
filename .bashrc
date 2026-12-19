# tmuxを自動起動する
if [ -z "$TMUX" ] && [ -t 1 ]; then
    tmux attach || tmux new
fi

# プロンプト
PS1="\[\e[01;34m\]\W\[\e[0m\]$ "

# エイリアス
alias grep='grep --color=auto'
alias ls='ls --color=auto'
alias c='clear'
