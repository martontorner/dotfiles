alias ..='cd ..'
alias ...='cd ../..'
alias cdd="cd ~/.dotfiles"
alias cdt="cd ~/tmp"

if command -v eza > /dev/null 2>&1; then
  alias ls='eza -l -aa -F --color=always --group-directories-first --icons --no-quotes --no-user --no-time --no-filesize'
  alias ll='eza -l -aa -g -F --color=always --group-directories-first --icons --no-quotes'
  alias lll='ll --links --git --git-repos'

  alias lt='eza -l -a -F --color=always --group-directories-first --tree --icons --no-quotes --no-user --no-time --no-filesize --no-permissions --git-ignore'
  alias llt='eza -l -a -F --color=always --group-directories-first --tree --icons --no-quotes'

  alias gls='ls'
  alias gll='ls -l -a -h -v -F --color=always --group-directories-first'
else
  alias ll='ls -l -a -h -v -F --color=always --group-directories-first'
fi
alias tree='tree -C --dirsfirst'

if command -v fzf > /dev/null 2>&1; then
  alias h='history -na 0 | fzf --bind "ctrl-y:execute-silent(echo -n {1..} | pbcopy)+abort" --color header:italic --header "Press CTRL-Y to copy command into clipboard"'
else
  alias h='history -na 0'
fi


if command -v batcat > /dev/null 2>&1; then
  alias bat="batcat --paging=never"
  alias batp="batcat -pp"
else
  alias bat="bat --paging=never"
  alias batp="bat -pp"
fi

alias t='tmux'
alias tls='tmux list-sessions'
alias tsn='tmux new-session \; set -g base-index 1 \; setw -g pane-base-index 1 \; set-option -g renumber-windows on'
alias tsk='tmux kill-session'
alias ta='t attach'
alias td='t detach'
alias twn='t new-window'
alias twf='t find-window'
alias tws='t select-window'
alias twk='t kill-window'

alias g='git'
alias gcl='g clone'
alias gco='g checkout'
alias gs='g stage'
alias gsa='gs --all'
alias gu='g unstage'
alias gua='gu'
alias gc='g commit'
alias gcf='gc --fixup'
alias gcm='gc -m'
alias gca='gc --amend'
alias gcam='gca -m'
alias gcan='gca --no-edit'
alias gst='g status -s'
alias gpl='g pull --rebase=true --verbose'
alias gpla='gpl --autostash'
alias gps='g push'
alias gpsf='g push --force-with-lease'
alias gb='g branch'
alias gbl='g branch -v'
alias gbr='g branch -vr'
alias gba='g branch -va'
alias gbd='g branch -d'
alias gbdd='g branch -D'
alias gbdf='git branch -vv | grep "gone]" | cut -d " " -f 3 | xargs -rp git branch -D'
alias gsw='g switch'
alias gswc='gsw -c'
alias gf='g fetch'
alias gfa='gf --all --tags'
alias gfap='gfa --prune --prune-tags'
alias gr='g rebase'
alias grc='gr --continue'
alias gra='gr --autosquash'
alias gri='gr --interactive'
alias gria='gri --autosquash'
alias gru='gr --update-refs'
alias grua='gru --autosquash'
alias grui='gru --interactive'
alias gruia='grui --autosquash'
alias gl='g log --graph --pretty=compact'
alias gls='gl -n 20'
alias gla='gl --all'
alias gclf='gco -- . && g clean -df'
alias gsap='gsa && gcan && gpsf'
alias gfadf='gfap && gbdf'

alias v='vim'
alias grep='grep --color=auto'

alias a='. .venv/bin/activate > /dev/null 2>&1 || . .venv/Scripts/activate > /dev/null 2>&1 || . venv/bin/activate > /dev/null 2>&1 || . venv/Scripts/activate > /dev/null 2>&1'
alias j='jupyter'
alias jlb='j lab'
alias jnb='j notebook'

alias hostfile='sudo vim /etc/hosts'
alias gip='curl https://api.ipify.org ; echo'
alias lip='ifconfig | egrep -o $IP_REGEX'

alias d='docker'
alias dls='d ps --no-trunc --format="table {{.Names}}\t{{.Status}}\t{{.Image}}\t{{.Ports}}" | (read -r; printf "%s\n" "$REPLY"; sort -k 1)'
alias dla='d ps -a --no-trunc --format="table {{.Names}}\t{{.Status}}\t{{.RunningFor}}\t{{.Size}}\t{{.Image}}\t{{.Command}}\t{{.Ports}}" | (read -r; printf "%s\n" "$REPLY"; sort -k 1)'
alias dli='d image ls'
alias dlit='dli --all --tree'
alias dlv='d volume ls'
alias dln='d network ls'
alias dlg='d logs'
alias dxc='d exec -i -t'

if docker compose version > /dev/null 2>&1; then
  alias c='docker compose'
else
  # fallback to old docker-compose
  alias c='docker-compose'
fi
alias cup='c up -d'
alias cwn='c down'

alias k='kubectl'
alias kcf='k config'
alias kns='kcf set-context --current --namespace'
alias klg='k logs'
alias kap='k apply'
alias kapk='kap -k'
alias kapp='kap --prune'
alias kappk='kapp -k'
alias kdl='k delete'
alias kdlk='kdl -k'
alias kgt='k get'
alias kgtp='kgt pods'
alias kgtd='kgt deployments'
alias kgts='kgt services'
alias kgti='kgt ingresses'
alias kgtn='kgt namespaces'
alias kds='k describe'
alias kdsp='kds pod'
alias kdsd='kds deployment'
alias kdss='kds service'
alias kdsi='kds ingress'
alias kdsn='kds namespace'

alias utcnow='date -u "+%Y-%m-%dT%H:%M:%SZ"'
alias epochnow='python3 -c "import time;print(time.time_ns())"'

alias uuidgen='uuidgen | tr "[:upper:]" "[:lower:]"'
