# ~/.profile is executed only for login shells. (bash -l)
# This file is not read by bash if ~/.bash_profile or ~/.bash_login exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
# umask 022

# Launch bash if it isn't the current shell
# Can't use the bash shortcut &> because we might be running in a shell that doesn't support it
if command -v bash >/dev/null 2>&1 && [ -z "$BASH_VERSION" ]; then
	exec bash -li
	exit
fi

# Source files
# . is a shortcut for 'source' that works in sh too
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -f "$HOME/.rokit/env" ] && . "$HOME/.rokit/env"

if [ ! -z "$BASH_VERSION" ]; then
	[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
fi
