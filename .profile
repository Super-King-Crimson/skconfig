# ~/.profile is executed only for login shells. (bash -l)
# This file is not read by bash if ~/.bash_profile or ~/.bash_login exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
# umask 022

# Launch bash if it isn't the current shell
if command -v bash &>/dev/null && [ -z "$BASH_VERSION" ]; then
	exec bash -li
	exit
fi

# Source files
. "$HOME/.cargo/env"
. "$HOME/.rokit/env"
. "$HOME/.bashrc"
