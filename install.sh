#!/usr/bin/env bash
# Install the devdocs-deploy command on Linux/macOS (and Git Bash, best-effort).
#
# Adds this repo's folder to PATH so `devdocs-deploy` is callable from any
# directory. Idempotent. Source this script (`source ./install.sh`) to also
# make the command work in the current shell with no restart; new shells pick
# it up automatically.
#
# Safe to source: runs in a function, uses `return` (never `exit`), and does
# NOT alter the calling shell's options (no leaked `set -e`, etc.).

_devdocs_install() {
	# Resolve the real directory of THIS installer, following symlinks.
	local self d repo script line added rc
	self="${BASH_SOURCE[0]:-$0}"
	while [ -h "$self" ]; do
		d="$(cd -P "$(dirname "$self")" >/dev/null 2>&1 && pwd)"
		self="$(readlink "$self")"
		case "$self" in /*) ;; *) self="$d/$self" ;; esac
	done
	repo="$(cd -P "$(dirname "$self")" >/dev/null 2>&1 && pwd)"

	script="$repo/devdocs-deploy"
	if [ ! -f "$script" ]; then
		echo "error: $script not found" >&2
		return 1
	fi
	chmod +x "$script" 2>/dev/null || true

	case ":$PATH:" in
		*":$repo:"*)
			echo "already on PATH: $repo"
			;;
		*)
			line="export PATH=\"$repo:\$PATH\""
			added=""
			for rc in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile"; do
				[ -e "$rc" ] || continue
				if ! grep -qF "$line" "$rc"; then
					printf '\n# added by devdocs-deploy install.sh\n%s\n' "$line" >>"$rc"
					added="$added $rc"
				fi
			done
			# If no rc existed, create ~/.profile so new login shells get it.
			if [ -z "$added" ] && ! grep -qsF "$line" "$HOME/.profile" 2>/dev/null; then
				printf '\n# added by devdocs-deploy install.sh\n%s\n' "$line" >>"$HOME/.profile"
				added=" $HOME/.profile"
			fi
			export PATH="$repo:$PATH"
			echo "added to PATH in:$added"
			;;
	esac

	hash -r 2>/dev/null || true
	echo ""
	echo "Installed. Try:  devdocs-deploy --help"
	echo "New shells work automatically. If you ran this with 'bash install.sh'"
	echo "instead of 'source', open a new shell to pick it up."
	return 0
}

_devdocs_install
_devdocs_install_rc=$?
unset -f _devdocs_install
# Do not leak a nonzero status into an interactive `source` (would trip a
# caller's own `set -e`); surface it only when executed as a subprocess.
case "${BASH_SOURCE[0]:-$0}" in
	"$0") exit "$_devdocs_install_rc" ;;
esac
unset _devdocs_install_rc
