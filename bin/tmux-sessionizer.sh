#!/bin/sh

switch_to() {
    if [ -z "$TMUX" ]; then
        tmux attach-session -t "$1"
    else
        tmux switch-client -t "$1"
    fi
}

has_session() {
    tmux list-sessions | grep -q "^$1:"
}

hydrate() {
    if [ -f "$2/.tmux-sessionizer" ]; then
        tmux send-keys -t "$1" "source $2/.tmux-sessionizer" c-M
    elif [ -f "$HOME/.tmux-sessionizer" ]; then
        tmux send-keys -t "$1" "source $HOME/.tmux-sessionizer" c-M
    fi
}

if [ $# -eq 1 ]; then
    selected=$1
else
    selected_name=$(fd . --base-directory ~/ -u -d 1 -td -tl --format "{/}" | fzf --color -1 --popup center,60%,border-native)
    selected="$HOME/$selected_name"
    selected_name=$(echo "$selected_name" | tr . _)
fi

if [ -z "$selected_name" ]; then
    exit 0
fi

tmux_running=$(pgrep tmux)

if [ -z "$TMUX" ] && [ -z "$tmux_running" ]; then
    tmux new-session -s "$selected_name" -c "$selected"
    #    hydrate $selected_name $selected
    exit 0
fi

if ! has_session "$selected_name"; then
    tmux new-session -ds "$selected_name" -c "$selected"
#    hydrate $selected_name $selected
fi

switch_to "$selected_name"
