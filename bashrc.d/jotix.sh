### jotix.sh

export EDITOR=nvim
export VISUAL=nvim
export SYSTEMD_EDITOR=$EDITOR

### eza/ls aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias eza='eza --group-directories-first'
alias la='eza -lha'
alias l=la
alias ll='eza -l'
alias ls=eza
alias lt='eza --tree'

### fecha
alias hoy='date +%F'
alias ahora="date '+%Y-%m-%d %H:%M:%S'"
alias ayer='date -d yesterday +%F'

### bat alias
alias cat=bat

### zoxide
alias z=zoxide

### git root folder
alias gitroot='cd $(git rev-parse --show-toplevel)'
alias gr=gitroot

### editor
alias vim=$EDITOR
alias vi=$EDITOR
alias hx=$EDITOR
alias ed=$EDITOR

### camara
alias camara='mpv rtsp://jujodeve:SuperJoti3275@192.168.0.6/stream1 --profile=low-latency --no-audio'
alias camera=camara

### arch-config
alias cdc='cd ~/Projects/arch-config'

### filofem cd
alias ffcd='cd ~/Projects/filofem'

### notes cd
alias cdn='cd /mnt/data/Nextcloud/Notes'

### git prompt
GIT_PS1_SHOWDIRTYSTATE=1
GIT_PS1_SHOWSTASHSTATE=1
GIT_PS1_SHOWUNTRACKEDFILES=1
GIT_PS1_SHOWUPSTREAM=1
GIT_PS1_SHOWCOLORHINTS=1

PROMPT_COMMAND='PS1_CMD1=$(__git_ps1 " (%s)")'; PS1='\[\e[38;5;40m\]┬─\[\e[38;5;35m\](\[\e[38;5;38m\]\t\[\e[38;5;35m\])\[\e[0m\] \[\e[38;5;35m\](\[\e[38;5;197m\]\j\[\e[38;5;35m\])\[\e[0m\] \[\e[38;5;35m\](\[\e[38;5;46m\]\H\[\e[38;5;35m\])\[\e[0m\] \[\e[38;5;35m\](\[\e[38;5;51m\]\w\[\e[38;5;35m\])\[\e[0m\]${PS1_CMD1}\n\[\e[38;5;40m\]╰─>\$\[\e[0m\] '

colorscript -r
