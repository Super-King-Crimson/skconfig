### PATH
# for npm i -g installs (and node) being available globally without doing any bs
# will be written to by .bashrc, which is why we export it
export NVM_DIR="$HOME/.nvm"

if [ -d "$NVM_DIR" ] ; then
	for bin in $NVM_DIR/versions/node/*; do
		if [ -d "$bin/bin" ] ; then
			export PATH="$bin/bin:$PATH"
		fi
	done
fi

mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/Binaries/bin"
export PATH="$HOME/Binaries/bin:$HOME/.local/bin:$PATH"



### Exports
export dt="$HOME/Desktop"
export dl="$HOME/Downloads"
export dc="$HOME/Documents"
export pc="$HOME/Pictures"
export vd="$HOME/Videos"
export as="$HOME/Assets"
export bn="$HOME/Binaries"
export pb="$HOME/Public"
export mo="$HOME/Mount"
export so="$HOME/src"
export rc="$HOME/.bashrc"
export va="$HOME/Vault"
export nts="$HOME/Documents/notes"
export bin="$HOME/.local/bin"
export auto="$HOME/.config/autostart"
mkdir -p $dt $dl $dc $pc $vd $as $bn $pb $mo $so $va $nts $bin $auto

if [ -e /mnt/c ]; then
	export win="/mnt/c/Users/skc"
fi

export EDITOR="env XDG_CONFIG_HOME=$HOME/.config XDG_DATA_HOME=$HOME/.local/share XDG_STATE_HOME=$HOME/.local/state XDG_CACHE_HOME=$HOME/.cache $(which nvim)"
export VISUAL="$EDITOR"
export SUDO_EDITOR="$EDITOR"
export TERMINAL="kitty"
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'
export GPG_TTY=$(tty)

# make less display nerdfont shit
export LESSCHARSET="utf-8"

# man with nvim
# bar to chain commands, using ANSI C quoting to put multiple single quotes
export MANPAGER='nvim +Man!'

# I alt+f4 out of windows so much so i'm writing every command
export PROMPT_COMMAND="history -a"



### Only continue if not running interactively
case $- in
	*i*);;
	*) return;;
esac



### Lazy loads

nvm () { __lazy_nvm nvm "$@"; }
node () { __lazy_nvm node "$@"; }
npm () { __lazy_nvm npm "$@"; }
npx () { __lazy_nvm npx "$@"; }

__lazy_nvm() {
	unset -f __lazy_nvm nvm node npm npx

	# load nvm
	[ -s "$NVM_DIR/nvm.sh" ] && builtin source "$NVM_DIR/nvm.sh"
	[ -s "$NVM_DIR/bash_completion" ] && builtin source "$NVM_DIR/bash_completion"

	# Instantly execute whatever command initiated the trigger block
	$@
}



### Shell options
# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000

# you can use ** in glob to recurse into directories
shopt -s globstar

# automatically updates window size
shopt -s checkwinsize
shopt -s histappend

# dollar signs for cd shortcuts
shopt -u cdable_vars

# case insensitive autocomplete
bind "set completion-ignore-case on"

# Colors
set_PS1() {
	local boldblack='\[\033[01;30m\]'
	local boldred='\[\033[01;31m\]'
	local boldgreen='\[\033[01;32m\]'
	local boldyellow='\[\033[01;33m\]'
	local boldblue='\[\033[01;34m\]'
	local boldmagenta='\[\033[01;35m\]'
	local boldcyan='\[\033[01;36m\]'
	local boldwhite='\[\033[01;37m\]'
	local reset='\[\033[00m\]'

	local username_color=$boldgreen
	local hostname_color=$boldcyan
	local directory_color=$boldblue
	local tail_color=$reset

	local color_prompt='yes'
	local prompt='$'

	local host1="11yochild"
	local host2="superkingcraptop"

	local host=$(hostname)

	if [[ $host == $host1 ]] ; then
		username_color=$boldcyan
		directory_color=$boldblue
		unset host
	elif [[ $host == $host2 ]]; then
		username_color=$boldwhite
		directory_color=$boldmagenta
		unset host
	fi

	# Handle terminals that don't support color
	case "$TERM" in
		dumb) color_prompt='no';;
		mono) color_prompt='no';;
		vt100) color_prompt='no';;
	esac

	if [ "$color_prompt" == 'no' ]; then
		PS1="$\u${name:+ [$name]} \w $prompt "
		return
	fi

	PS1="${username_color}\u${hostname_color}${host:+ [$host]} ${directory_color}\w ${tail_color}${prompt} ${reset}"
}
set_PS1
unset set_PS1



### Keybinds
# Ctrl + Backspace: Delete one word backward
bind '"\C-h": backward-kill-word'

# Autocomplete (like zsh kinda not really)
bind 'TAB: complete'
bind '\C-y: menu-complete'
bind '"\C-e": menu-complete-backward'

# Shift + End (for use with keyd)
bind '"\e[1;2F": kill-whole-line'

# enable programmable completion features
if [ -f /usr/share/bash-completion/bash_completion ]; then
	source /usr/share/bash-completion/bash_completion
elif [ -f /etc/bash_completion ]; then
	source /etc/bash_completion
fi



### Aliases and functions
alias mv='mv -i'
alias ls='command ls --color=auto -AF'
alias la='command ls --color=auto -aF'
alias l='command ls --color=auto -F'
alias ll='command ls -alhF'
alias cp='cp -ir'
alias d='cd'
alias v='nvim'
alias quit='exit'
alias ':q'="exit"
# use --level to control maxdepth
alias tree="eza -AT --color=always --icons=always"
alias kssh='kitty +kitten ssh'
alias pse="ps -e -o pid,command"

alias grep='grep --color=auto -iP'
# Cool grep options:
## builtin source matches any character
## *: 0+, +; 1+ {a,b}: a-b
## -o (nly match)
## -n (include line numbers, follow with a | cut -d: -f1 to get them out)
## -v (invert match)
## -r (ecursive)
## -i(gnore case)
## -P (use perl's backslash regex (\w, \b, \s, $, ^)
## character classes: [a-zA-Z] (or [a-z] with -i), you can match not with ^ at beginning ([^a-z])

cd() {
	builtin cd "$@" && ls
}

cdback() {
	local count=${1:-1}
	local path=""
	for ((i=0; i<count; i++)); do path="../$path"; done
	cd "$path"
}
alias '..'=cdback

# -f forces colorization for batcat, -R tells less to render colors
# add '-S' argument to trim lines
bat() {
	local batcatpager="less -R"

	for arg in "$@"; do
		case "$arg" in
			-S) batcatpager="less -RS";;
			*);;
		esac
	done

	batcat -f --style="header-filename,rule,numbers" --paging=always --pager="$batcatpager" "$@"
}

export CLIPBOARD="xclip -sel clipboard"
export CLIPBOARD_METHOD="xclip"
if [ ! -z "$TMUX" ]; then
	CLIPBOARD='tmux load-buffer -w -'
	CLIPBOARD_METHOD="tmux"
elif [ ! -z "$SSH_CONNECTION" ]; then
	CLIPBOARD='printf "\033]52;c;%s\a" "$(base64 -w 0)"'
	CLIPBOARD_METHOD="OSC52"
elif [ ! -z "$WSL_DISTRO_NAME" ]; then
	CLIPBOARD='clip.exe'
	CLIPBOARD_METHOD="clip.exe"
fi

clip() {
	# prints to the terminal
	(
		set -euo pipefail
		tee /dev/tty | $CLIPBOARD
	)

	if [ $? -eq 0 ]; then
		printf '\n^^^\nCopied to clipboard. (used %s)\n' "$CLIPBOARD_METHOD"
	else
		printf 'Failed to copy to the clipboard. (used %s)\n' "$CLIPBOARD_METHOD"
	fi
}

skconfig() {
	git --git-dir="$HOME"/.skconfig --work-tree="$HOME" "$@"
}
builtin source /usr/share/bash-completion/completions/git
__git_complete skconfig git

run() {
	nohup "$@" &>/dev/null &
}


### External functions
bash_scripts_path="$HOME/bash_scripts"
# checks if any scripts exist under this glob and if not returns an error code (which fails the if)
if compgen -G "$bash_scripts_path/*.bash" >/dev/null; then
	for script in "$bash_scripts_path"/*.bash; do
		builtin source "$script"
	done
else 
	echo "Hey where'd your scripts go" >&2
fi

# --- SAFEME ALIASES (START) ---
if [ -f /usr/local/bin/safe-rm ]; then
	alias rm='/usr/local/bin/safe-rm'
elif [ -f $HOME/.local/bin/safe-rm ]; then
	alias rm='$HOME/.local/bin/safe-rm'
fi

# Force bash to expand aliases after sudo otherwise it would bypass everything
alias sudo='sudo '
export SAFERM_confirmPhrases='eradicate them ; remove them ; send them away ; delete them ; confirm ; proceed'
export SAFERM_triggerCount=10

# Run a check if installed (useful for users who frequently pull down their configuration from github, etc)
# If safe-rm is installed, this will do absolutely nothing
amisafe -i
# --- SAFEME ALIASES (END) ---
. "$HOME/.cargo/env"
. "$HOME/.rokit/env"
