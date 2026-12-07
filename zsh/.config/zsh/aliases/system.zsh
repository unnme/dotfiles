# eza
alias ls="eza --icons"
alias ll="eza -l --icons --git"
alias la="eza -la --icons --git"
alias lt="eza --tree --icons -a --git-ignore"

alias iip="ipconfig getifaddr en0"
alias oip="curl https://ipinfo.io/ip"

alias cat="bat --paging=never"
alias df='df -h'

alias vi="nvim"
alias sudo='sudo '

# SSH tunnels
alias xui-tunnel='ssh -fNL 44324:127.0.0.1:44324 h2.nexus && echo "http://localhost:44324/ZhmLxYqejOt6LuiHjz/"'
alias xui-tunnel-close='pkill -f "ssh -fNL 44324"'

# superseedr
alias ssdr="superseedr"

# zk notes
alias zke="zk edit --interactive"
