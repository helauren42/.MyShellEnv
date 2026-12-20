# CONST

ERROR_REQUIRES_ARG="Error: requires an argument"

# WELCOME

# PACKAGE MANAGERS

paci() {
  sudo pacman -Sy $@ --noconfirm --needed
}
yayi() {
  yay -Sy $@ --noconfirm --needed
}
parui() {
  paru -Sy $@ --noconfirm --needed
}

# PATHS

export PATH=$HOME/.local/bin:$PATH
export PATH="$PATH:~/Qt/Tools/QtCreator/bin"
export PATH="$PATH:$HOME/.local/share/nvim/mason/bin"
export PATH=$PATH:$HOME/.local/opt/go/bin
export PATH=$PATH:$(go env GOPATH)/bin
export PATH=$PATH:~/go/bin

export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$ANDROID_HOME/platform-tools:$PATH
export ANDROID_SDK_ROOT=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/platform-tools

# ENV

export EDITOR=nvim
export VISUAL=nvim

# github

alias gl="git log"
alias gd="git diff"
alias gs="git status"

alias ga="git add"
alias gc="git commit -m"
alias gp='GIT_SSH_COMMAND="ssh -4" git push'
alias git4='GIT_SSH_COMMAND="ssh -4 -o ConnectTimeout=10"'
alias sw="git switch"
alias pull="git pull origin"
alias pullmas="git pull origin master"

alias gb="git branch"

alias gca="git commit --amend"

alias grmc="git rm -r --cached"

alias gitsubmoduleup="git submodule update --init --recursive"

alias sw="git switch"
alias pull="git pull origin"
alias pullma="git pull origin main"

gt() {
  if [ -z $1 ]; then
    echo $ERROR_REQUIRES_ARG
  else
    ga . && gc "$1" && gp
  fi
}

# Command functions

reindent() {
  python3 $HOME/.MyShellEnv/scripts/reindent.py $@
}

detach() {
  $@ &
  disown
}

drawio() {
  outnull detach ~/.local/drawio.AppImage
}

recpp() {
  clear && c++ *.cpp && ./a.out
}

basereactnodeproject() {
  cp -r $HOME/.MyShellEnv/files/basereactnode/ ./basereactnode
}

basegitignore() {
  cp $HOME/.MyShellEnv/files/basegitignore ./.gitignore
}

basemakefile() {
  cp $HOME/.MyShellEnv/files/basemakefile ./Makefile
}

matchCss() {
  python3 $HOME/.MyShellEnv/scripts/matchCss.py $@
}

filelinesep() {
  python3 $HOME/.MyShellEnv/scripts/file_line_sep.py $@
}

builddojo() {
  python3 $HOME/.MyShellEnv/scripts/build_dojo_dir.py $@
}

processgrep() {
  ps aux | grep $@ | grep -v "grep"
}

i2pstart() {
  $HOME/.MyShellEnv/scripts/i2p_start.sh
}

stderrnull() {
  "$@" 2>/dev/null
}

stdoutnull() {
  "$@" 1>/dev/null
}

outnull() {
  "$@" 2>/dev/null 1>/dev/null
}

touchx() {
  touch "$@" && chmod u+x "$@"
}

# Alias

## Python
alias mypyvenv="source ~/.MyShellEnv/pyvenv/venv/bin/activate"
alias p="python3"
alias pymvenv="python3 -m venv venv"
alias pyvenv="source venv/bin/activate"
alias pipr="pip install -r requirements.txt"

alias rm="gio trash"

alias Obsidian="nohup ~/.local/bin/Obsidian-1.8.7.AppImage &"
alias Joplin="nohup ~/.local/bin/Joplin-3.2.12.AppImage &"

alias sozsh="source ~/.zshrc"

alias nv="nvim"

cd() {
  if echo "$1" | grep -q '^[.]\+$'; then
    local n=${#1}
    local up=""
    for ((i = 1; i < n; i++)); do up+="../"; done
    builtin cd "$up"
  else
    builtin cd "$@"
  fi
}

alias ..="cd .."
alias ...="cd ..."
alias ....="cd ...."
alias .....="cd ....."
alias ......="cd ......"

# arch

alias autoremove="sudo pacman -Rns $(pacman -Qtdq)"
alias pac="sudo pacman -Sy"

# current

alias getsshvps="source ~/.MyShellEnv/.hidden/getsshvps.sh"

screen_share() {
  dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=mango
}

alias darkmode="gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'"

alias lightmode="gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'"

alias updateMirros="sudo reflector --country France,Germany,Netherlands --protocol https --latest 10 --sort rate --save /etc/pacman.d/mirrorlist"
