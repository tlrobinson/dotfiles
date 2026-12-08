source ~/.antigen/antigen.zsh

# Load the oh-my-zsh's library.
antigen use oh-my-zsh

# Bundles from the default repo (robbyrussell's oh-my-zsh)

antigen bundle git
antigen bundle git-extras
antigen bundle git-flow

antigen bundle docker
antigen bundle heroku
antigen bundle lein

antigen bundle command-not-found
antigen bundle ssh-agent
antigen bundle autojump
antigen bundle common-aliases
antigen bundle compleat
antigen bundle web-search
antigen bundle z

# node
antigen bundle node
antigen bundle npm

zstyle ':omz:plugins:nvm' lazy yes
antigen bundle nvm

# python
antigen bundle pip
antigen bundle python
antigen bundle virtualenv

# Syntax highlighting bundle.
antigen bundle zsh-users/zsh-completions
antigen bundle zsh-users/zsh-autosuggestions
antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-history-substring-search ./zsh-history-substring-search.zsh

# OS specific plugins
if [[ $CURRENT_OS == 'OS X' ]]; then
  antigen bundle brew
  antigen bundle brew-cask
  antigen bundle gem
  antigen bundle osx
elif [[ $CURRENT_OS == 'Linux' ]]; then
  # None so far...
elif [[ $CURRENT_OS == 'Cygwin' ]]; then
  antigen bundle cygwin
fi

# Load the theme.
antigen theme robbyrussell

# Tell antigen that you're done.
antigen apply

# Show hostname in prompt when logged in remotely, or inside herdr (whose panes
# may be viewed from another machine via `herdr --remote`, but don't inherit SSH vars
# when the herdr server was started locally)
if [[ -n "$SSH_CONNECTION" || -n "$SSH_CLIENT" || -n "$SSH_TTY" || -n "$HERDR_ENV" ]]; then
  PROMPT="%{$fg_bold[yellow]%}%m%{$reset_color%} $PROMPT"
fi

# PATH
[ -d "/usr/local/sbin" ] && export PATH="/usr/local/sbin:$PATH"

# iTerm
[ -s "$HOME/.iterm2_shell_integration.zsh" ] && source "$HOME/.iterm2_shell_integration.zsh"

# ZSH autosuggestions
[ -s "/usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "/usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# ALIASES AND FUNCTIONS

alias httpserver="sudo python -m SimpleHTTPServer 80"
alias smtpserver="sudo python -m smtpd -n -c DebuggingServer localhost:25"
alias nmap++="sudo nmap -sS -sU -T4 -A -v -PE -PP -PS80,443 -PA3389 -PU40125 -PY -g 53 -script 'default or (discovery and safe)'"

alias esphome-docker="docker run --rm -v "${PWD}":/config -it esphome/esphome"

ubuntu() {
  docker build -t ubuntu-tlrobinson - << EOF
FROM ubuntu
RUN apt-get update
RUN apt-get install -y git zsh
WORKDIR /root
RUN git init
RUN git remote add origin https://github.com/tlrobinson/dotfiles.git
RUN git pull origin master
RUN /bin/zsh
ENTRYPOINT ["/bin/zsh"]
EOF
  docker run --rm -it ubuntu-tlrobinson
}
