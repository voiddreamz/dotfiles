# .zprofile
# @author nate zhou
# @since 2025
# zsh specific profile

[ -f "${HOME}/.config/shell/profile.sh" ] && . "${HOME}/.config/shell/profile.sh"

[ -d "${XDG_CACHE_HOME}/zsh" ] || mkdir -p "${XDG_CACHE_HOME}/zsh"

[ -d "${XDG_STATE_HOME}/zsh" ] || mkdir -p "${XDG_STATE_HOME}/zsh"
export HISTFILE="${XDG_STATE_HOME}/zsh/history"

export HISTORY_IGNORE="(cd|cd -|cd ..|pwd|ls|exit|)"
export PATH="$HOME/.local/bin:$PATH"

if [ -z "$WAYLAND_DISPLAY"] && [ "$(tty)" = "/dev/tty1" ]; then
    exec startw
fi


# Added by Antigravity CLI installer
export PATH="/home/voiddreamz/.local/bin:$PATH"
