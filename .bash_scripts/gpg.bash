enc-dir() {
	local target
	local out

	pusage() {
		echo "Usage: enc-dir -o <OUT-PATH> <TARGET-DIR>" >&2
	}

	while [ $# -gt 0 ]; do
		case "$1" in
			-o)
				out="$2"
				shift 2
				;;
			-*) pusage && return 1;;
			*)
				# attempt to set the target twice
				if [ ! -z "$target" ]; then
					pusage && return 1
				fi

				target=$1
				shift
				;;
		esac
	done

	# target never set
	if [ -z "$target" ] || [ -z "$out" ]; then
		pusage && return 1
	fi
	
	out=$(realpath "$out")
	target=$(realpath "$target")

	if [ "$out" == "$target" ]; then
		echo Out path and target directory to encrypt cannot be the same >&2
		pusage && return 1
	fi

	if [ ! -d "$target" ]; then
		echo That\'s not a directory man... >&2
		pusage && return 1
	fi

	# dumb stupid way of creating just the directory of the target path
	mkdir -p "$out"
	/bin/rm -rf "$out"

	(
		set -euo pipefail
		builtin cd "$target"
		tar -cf - . | gpg --symmetric --armor > "$out"
	)

	local res=$?
	echo

	if [ $res -eq 0 ]; then
		echo "Successfully encrypted $target to $out."
	else
		echo "Failed to encrypt $target."
	fi

	unset -f pusage
}

dec-dir() {
	local target
	local out

	pusage() {
		echo "Usage: dec-dir -o <OUT-PATH> <TARGET>" >&2
	}

	while [ $# -gt 0 ]; do
		case "$1" in
			-o)
				out="$2"
				shift 2
				;;
			-*) pusage && return 1;;
			*)
				# attempt to set the target twice
				if [ ! -z "$target" ]; then
					pusage && return 1
				fi

				target=$1
				shift
				;;
		esac
	done

	# target never set
	if [ -z "$target" ] || [ -z "$out" ]; then
		pusage && return 1
	fi
	
	out=$(realpath "$out")
	target=$(realpath "$target")

	if [ "$out" == "$target" ]; then
		echo Out path and target file to decrypt cannot be the same >&2
		pusage && return 1
	fi

	if [ -e "$out" ]; then
		read -rp "Out path '$out' exists. Overwrite? [y/N]: " reply
		case "$reply" in
			[yY]|[yY][eE][sS])
				/bin/rm -rf -- "$out";;
			*)
				echo "Aborted." >&2
				return 1
				;;
		esac
	fi
	mkdir -p "$out"

	(
		set -euo pipefail
		gpg --decrypt "$target" | tar -C "$out" -xf -
	)

	local res=$?
	echo

	if [ $res -eq 0 ]; then
		echo "Successfully decrypted $target to $out."
	else
		echo "Failed to decrypt $target."
	fi

	unset pusage
}
