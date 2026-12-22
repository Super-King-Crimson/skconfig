### PATH
SKC_BASH_HOME=$(cd $(dirname ${BASH_SOURCE[0]}) &>/dev/null && pwd)

### Exports
export dt="$SKC_BASH_HOME/Desktop"
export dl="$SKC_BASH_HOME/Downloads"
export dc="$SKC_BASH_HOME/Documents"
export pc="$SKC_BASH_HOME/Pictures"
export vd="$SKC_BASH_HOME/Videos"
export as="$SKC_BASH_HOME/Assets"
export bn="$SKC_BASH_HOME/Binaries"
export mo="$SKC_BASH_HOME/Mount"
export so="$SKC_BASH_HOME/src"
export va="$SKC_BASH_HOME/Vault.enc"
export rc="${BASH_SOURCE[0]}"
export nts="$SKC_BASH_HOME/Documents/notes"
export bin="$SKC_BASH_HOME/.local/bin"
export nul="/dev/null"
export ram="/dev/shm/$(whoami)"
mkdir -p "$ram"

# TODO: make this get home directory of local windows user. i know its possible
if [ -e /mnt/c ]; then
	export win="/mnt/c/Users"
fi

# for npm i -g installs (and node) being available globally without doing any bs
export NVM_DIR="$SKC_BASH_HOME/.nvm"
if [ -d "$NVM_DIR" ] ; then
	for bin in $NVM_DIR/versions/node/*; do
		if [ -d "$bin/bin" ] ; then
			export PATH="$bin/bin:$PATH"
		fi
	done
fi

mkdir -p "$SKC_BASH_HOME/.local/bin"
mkdir -p "$SKC_BASH_HOME/Binaries/bin"
export PATH="$SKC_BASH_HOME/Binaries/bin:$SKC_BASH_HOME/.local/bin:$PATH"

if [ "$HOME" != "$SKC_BASH_HOME" ]; then
	mkdir -p "$HOME/.local/bin"
	export PATH="$HOME/.local/bin:$PATH"
fi

export EDITOR="vi"
if [ -d "$SKC_BASH_HOME/.config/nvim" ] && command -v nvim &>/dev/null; then
	cat << EOF > "$SKC_BASH_HOME/.bash_editor"
XDG_CONFIG_HOME=$SKC_BASH_HOME/.config
XDG_DATA_HOME=$SKC_BASH_HOME/.local/share
XDG_STATE_HOME=$SKC_BASH_HOME/.local/state
XDG_CACHE_HOME=$SKC_BASH_HOME/.cache
$(which nvim) "\$@"
EOF

	EDITOR="bash -li $SKC_BASH_HOME/.bash_editor"
fi

export VISUAL="$EDITOR"
export SUDO_EDITOR="$EDITOR"
export TERMINAL="kitty"
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# to restart gpg-agent, do:
# gpgconf --kill gpg-agent
export GPG_TTY=$(tty)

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

# make less display nerdfont shit
export LESSCHARSET="utf-8"

# use man with nvim/bat
MANPAGER='less -R'

if command -v nvim &>/dev/null; then
	export MANPAGER='nvim +Man!'
elif command -v batcat &>/dev/null; then
	export MANPAGER="batcat --language=man --style=plain --strip-ansi=always"
elif command -v bat &>/dev/null; then
	export MANPAGER="bat --language=man --style=plain --strip-ansi=always"
fi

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
	[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
	[ -s "$NVM_DIR/bash_completion" ] && ."$NVM_DIR/bash_completion"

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

# dollar signs for variables even when cd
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

	local host="$HOSTNAME"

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

	# ${var:+___} means insert ___ if var is set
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
	. /usr/share/bash-completion/bash_completion
elif [ -f /etc/bash_completion ]; then
	. /etc/bash_completion
fi



### Aliases and functions
alias mv='mv -i'
alias l='command ls --group-directories-first --color=auto -F'
alias ls='l -A'
alias la='l -a'
alias ll='l -alh'
alias cp='cp -ir'
alias d='cd'
alias e=$EDITOR
alias quit='exit'
alias ':q'="exit"
# use --level to control maxdepth
alias tree="eza -AT --color=always --icons=always"
alias kssh='kitty +kitten ssh'
alias pse="ps -e -o pid,command"

# so nobody was gonna tell me that bat used less by default :(
if command -v batcat &>/dev/null; then
	alias bat="batcat"
fi
export BAT_OPTS="--style=header-filename,rule,numbers"

alias grep='grep --color=auto -iP'
# Cool grep options:
## . matches any character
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

clip() {
	# prints to the terminal
	(
		set -euo pipefail
		tee /dev/tty | $CLIPBOARD
	) >&1

	if [ $? -eq 0 ]; then
		printf '\n^^^\nCopied to clipboard. (used %s)\n' "$CLIPBOARD_METHOD"
	else
		printf 'Failed to copy to the clipboard. (used %s)\n' "$CLIPBOARD_METHOD"
	fi
}

skconfig() {
	git --git-dir="$HOME"/.skconfig --work-tree="$HOME" "$@"
}
. /usr/share/bash-completion/completions/git
__git_complete skconfig git

run() {
	nohup "$@" &>/dev/null &
}

tmux() {
	if [ $# -eq 0 ]; then
		"$(which tmux)" new -As main
		return 0
	fi

	"$(which tmux)" "$@"
}

### Bash scripts
bash_scripts_path="$SKC_BASH_HOME/bash_scripts"
for script in $bash_scripts_path/*.bash; do
	if [ -s "$script" ]; then
		. "$script"
	else
		echo Failed to load $script >&2
	fi
done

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

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -f "$HOME/.rokit/env" ] && . "$HOME/.rokit/env"
