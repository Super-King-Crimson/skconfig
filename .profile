# ~/.profile is executed only for login shells. (bash -l)
# This file is not read by bash if ~/.bash_profile or ~/.bash_login exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
# umask 022

. "$HOME/.cargo/env"
. "$HOME/.rokit/env"

if [ -x /bin/bash ] && [ -z "$BASH_VERSION" ]; then
	exec /bin/bash -l
fi

### load rc
if [ -n "$BASH_VERSION" ]; then
	touch "$HOME/.bashrc"
	. "$HOME/.bashrc"
fi
