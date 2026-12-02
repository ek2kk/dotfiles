#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Safe to re-run: anything else in the way is kept as *.bak.<timestamp>.
set -eu

dotfiles=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)

link() {
	local destination=${2:-$1}
	local src=$dotfiles/$1 target=$HOME/$destination

	[ "$(readlink "$target" || true)" = "$src" ] && return 0

	mkdir -p "$(dirname "$target")"
	if [ -e "$target" ] || [ -L "$target" ]; then
		mv "$target" "$target.bak.$stamp"
		echo "backed up $destination to $destination.bak.$stamp"
	fi
	ln -s "$src" "$target"
	echo "linked $destination"
}

if [ "${1:-}" = --pycharm ]; then
	pycharm_options='Library/Application Support/JetBrains/PyCharm2026.3/options'
	if [ ! -d "$HOME/$pycharm_options" ]; then
		printf 'PyCharm settings directory not found: %s\n' "$HOME/$pycharm_options" >&2
		exit 1
	fi
	if pgrep -x pycharm >/dev/null; then
		printf 'Quit PyCharm before linking its settings.\n' >&2
		exit 1
	else
		[ "$?" -eq 1 ] || exit 1
	fi
	for file in editor-font.xml laf.xml colors.scheme.xml; do
		link ".config/pycharm/$file" "$pycharm_options/$file"
	done
	exit 0
fi

# Same files and checksums as https://typographic.systems/install.sh, but pinned here
install_font() {
	local name=$1 sha=$2 zip

	[ -e "$HOME/Library/Fonts/$name[wght].ttf" ] && return 0

	zip=$(mktemp)
	curl -fsSL -o "$zip" "https://typographic.systems/download/$name-1.002-ttf.zip"
	echo "$sha  $zip" | shasum -a 256 -c --status
	mkdir -p "$HOME/Library/Fonts"
	unzip -jqo "$zip" '*/variable/*.ttf' -d "$HOME/Library/Fonts"
	rm -f "$zip"
	echo "installed font $name"
}

for path in .zshenv .zprofile .zshrc; do
	link "$path"
done

for path in aerospace fastfetch ghostty git lazygit nvim starship.toml; do
	link ".config/$path"
done

# These directories also hold runtime data, so only the config file is linked
link .config/herdr/config.toml
link .config/codex/themes/kanagawa-dragon.tmTheme .codex/themes/kanagawa-dragon.tmTheme
link .config/codex/themes/kanagawa-dragon.tmTheme .perry-codex/themes/kanagawa-dragon.tmTheme
link .config/opencode/cli.json
link .config/pi/themes/kanagawa-dragon.json .perry-pi/themes/kanagawa-dragon.json
link .config/rex/init.lua
link .config/zed/settings.json
link .warp/settings.toml
link .warp/themes/kanagawa-dragon.yaml

install_font ObelMono 462b58d6d95e8541e01e45a9848c59f4fb24718c2d19706ad1476d2b617a5dd1
install_font ObelMonoMasked cfa91f8192bae87b0a9ccb6abf36d092b9149bf83e4d2d377c24ff82f06543a1
