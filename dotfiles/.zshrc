HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd extendedglob nomatch PROMPT_SUBST AUTO_LIST COMPLETE_ALIASES
unsetopt notify beep
bindkey -e

zstyle :compinstall filename '/home/arichter/.zshrc'
autoload -Uz compinit
compinit

if [[ -f "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh" ]]; then
  source "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"
fi

[ -f "/home/arichter/.ghcup/env" ] && . "/home/arichter/.ghcup/env" # ghcup-env

eval "$(pay-respects zsh --alias fuck)"

# pnpm
export PNPM_HOME="/home/arichter/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export PATH="$HOME/.cargo/bin:$PATH"

function preexec() {
  timer=$SECONDS
}

function precmd() {
  if [[ -n "$timer" ]]; then
    local length=$(( SECONDS - timer ))
    if (( length > 2 )); then
      if (( length >= 60 )); then
        LAST_CMD_DURATION="$(( length / 60 ))m$(( length % 60 ))s"
      else
        LAST_CMD_DURATION="${length}s"
      fi
    else
      LAST_CMD_DURATION=""
    fi
    unset timer
  else
    LAST_CMD_DURATION=""
  fi
}

PROMPT='%(0?.%F{green}%F{236}%K{green} $LAST_CMD_DURATION%F{green}%K{236}.%F{red}%F{236}%K{red} %? $LAST_CMD_DURATION%F{red}%K{236})%F{blue}%K{236} %~ %F{236}%k %F{red}%k%(!.#.$) %f'

alias ls="ls --color"
alias lsa="ls -A"
alias reload="exec zsh"
alias sudo="sudo -Es"
alias c='cd "$( (fd -Ht d . ~ 2>/dev/null; fd -Ht d -E "$HOME" . / 2>/dev/null) | sed "s|^$HOME|~|" | fzf --reverse --preview "ls {}"| sed "s|^~|$HOME|")"'
alias vim="nvim"
alias lg="lazygit"
alias rebuild='sudo nixos-rebuild switch --flake "/home/arichter/nixos-config#$(hostname)"'

switch() {
	"$@" &!; exit 
}

v() {
	dir="${1:-.}"
	fd -Ht f . "$dir" | fzf --reverse --preview="bat {}" | xargs -I {} nvim -c "cd $dir" "{}"
}

toggle() {
	pkill "$1" || "$1" &!
}

mkcd() {
	mkdir -p "$1" || return 1
	cd "$1" || return 1
}

mkcp() {
	if [[ $# -lt 1 ]]; then
		echo "Usage: mkcp <directory_name> [cc_flags]"
		return 1
	fi
	mkcd "$1" || return 1
	shift
	mkdir include
	mkdir src
	cat > build.sh << EOF
cc -I include -o main src/*.c -o main -Wall -Werror -Wextra -Wpedantic -std=c23 $@
./main
EOF
	chmod +x build.sh
	cat > src/main.c << EOF
#include <stdio.h>

int main(void) {
	printf("hello world\n");
}
EOF
}

if [[ "$(tty)" == "/dev/tty1" ]]; then
    exec start-hyprland &>/dev/null
fi

clear
echo "HELLO!" | figlet -f smslant | cowsay -nf stegosaurus | lolcat -S 15
