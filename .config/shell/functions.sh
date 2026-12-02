# .config/shell/functions.sh
# @since 2025,2026
# general functions for bash/zsh

sven(){
    sudo ln -s /etc/sv/$1 /var/service
}

# cd into parent
Cd() {
    cd "$(dirname $1)"
}

gcd() {
    cd $(git rev-parse --show-toplevel)
}
# avoid nested lf
lf() {
    [ -z "$LF_LEVEL" ] && command lf "$@" || exit &>/dev/null
}

lfcd() {
    cd "$(command lf -print-last-dir "$@")"
}

du() {
    printUsage() {
        if [ -z "$1" ]; then
                command du -aLhd1 "$PWD" 2> /dev/null | sort -rh
        else
            for file in "$@"; do
                command du -aLhd1 "$file" 2> /dev/null | sort -rh
                printf '\n'
            done
        fi
    }
    printUsage "$@" | sed '${/^[[:space:]]*$/d;}' | less -Xi
}

# print the 16 terminal colors
colors() {
    for i in {0..15}; do
        printf "\e[48;5;${i}m  \e[0m"
        [ $((($i + 1) % 8)) -eq 0 ] && printf "\n"
    done
}

print_err() {
    local RED='\033[0;31m'
    local RESET='\033[0m'
    echo -e ${RED}"${1}"${RESET}
}

# list git objects in the CWD
lg() {
    local branch="$(git branch --show-current 2> /dev/null)"
    local format='%(objectmode) %(objectsize:padded)%x09 %(path)%(objecttype)'

    local output="$(git ls-tree --format="$format" "$branch" 2> /dev/null)"
    if [ -z "$output" ]; then
        return
    else
        echo "$output" | sed 's/blob$//;s/tree$/\//'
    fi
}

# git show
gsh() {
    showHEAD() {
        git show HEAD'~'"$1"
    }
    [ -z "$1" ] && git show || showHEAD "$1"
}

# select a file owned by a package with fzf then edit
# fpl() {
#     file="$(pacman -Ql $@ | cut -d' ' -f2 \
#         | fzf --preview '${HOME}/.local/bin/scope {}' \
#               --preview-window bottom)"
#     [ -n "$file" ] && ${HOME}/.local/bin/rifle "$file"
# }

extract() {
    f="$1"
    case "$f" in
        *.tar) tar xf "$f" ;;
        *.zip|*.apk) unzip "$f" -d "$(basename $f | sed -E 's/.apk$|.zip$//')" ;;
        *.7z) 7z x "$f" ;;
        *.tar.gz|*.tgz|*.taz) tar xzf "$f" ;;
        *.gz) gunzip -k "$f" ;;
        *.tar.bz2|*.tbz2|*.tbz|*.tz2|*.tb2) tar xjf "$f" ;;
        *.bz2) bzip2 -dk "$f" ;;
        *.tar.xz|*.txz) tar xJf "$f" ;;
        *.xz) xz -dk "$f" ;;
        *.tar.zst|*.tzst) tar xf "$f" --zstd ;;
        *.zst) zstd -dk "$f" ;;
        *.rar) unrar -x "$f" ;;
    esac
}

gbkless() {
    iconv -f GBK -t UTF-8 "$1" | command less -Xi
}

# get task descriptions by task IDs from taskwarrior database
tskget() {
    parse() {
        case "$XDG_SESSION_TYPE" in
            tty) echo "$description" ;;
            wayland) echo "$description" | tee >(wl-copy) ;;
        esac
    }

    for id in "$@"; do
        description="$(task _get "$id".description)"
        parse "$description"
    done
}
