[ -f /etc/zshrc ] && . /etc/zshrc
[ -f ~/.zshrc-local ] && . ~/.zshrc-local
[ -f ~/.cargo/env ] && . ~/.cargo/env

export PATH=$PATH:/usr/local/zfs/bin:/usr/local/bin
export PS1="; "

# Emacs keyboard shortcuts
bindkey -e

alias find_shared="mdfind -onlyin /Users/jtb/Documents/ 'kMDItemIsShared == 1'"
alias jsc=/System/Library/Frameworks/JavaScriptCore.framework/Versions/A/Helpers/jsc
alias code="/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/code"
