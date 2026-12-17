#!/bin/sh

set -e
set -x

rm -f	~/.cshrc \
	~/.login \
	~/.mailrc \
	~/.profile \
	~/.Xdefaults

if [ -d ~/dotfiles ]; then
	cd ~/dotfiles
	git pull --ff-only
else
	git clone git@github.com:brbkr/dotfiles ~/dotfiles
fi

[ -d ~/.git ] || mkdir ~/.git
[ -d ~/.ssh ] || mkdir ~/.ssh
[ -d ~/.vim ] || mkdir ~/.vim

if [ ! -d ~/.fzf ]; then
	git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
	~/.fzf/install
fi

(cd ~/dotfiles; stow */)

# Wallpaper-driven Ghostty themes (macOS): needs hellwal; Hammerspoon keeps
# them updated afterwards.
if [ "$(uname)" = Darwin ]; then
	if command -v brew >/dev/null 2>&1 && ! command -v hellwal >/dev/null 2>&1; then
		brew install hellwal
	fi
	if command -v hellwal >/dev/null 2>&1; then
		~/bin/ghostty-wallpaper-theme -f || true
	fi
fi
