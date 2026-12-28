#!/bin/sh
# Shared by bootstrap and chezmoi scripts, including the first apply.
heading="==> chezmoi · $1"
printf '\n' >&2

if [ -t 2 ] && [ -z "${NO_COLOR:-}" ] && [ "${TERM:-}" != dumb ]; then
    gum=$(command -v gum || echo "$HOME/.nix-profile/bin/gum")
    # Catppuccin Mocha base on mauve.
    if [ -x "$gum" ] && "$gum" style --bold --foreground '#1e1e2e' \
        --background '#cba6f7' --padding '0 1' "$heading" >&2; then
        printf '\n' >&2
        exit 0
    fi
fi

printf '%s\n\n' "$heading" >&2
