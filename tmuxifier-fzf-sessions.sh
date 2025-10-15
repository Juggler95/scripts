#!/bin/bash
# tmuxifier-fzf.sh

LAYOUT_DIR="$HOME/.tmuxifier/layouts"

# List layouts and pick one
LAYOUT=$(ls "$LAYOUT_DIR" | fzf --prompt="Tmuxifier layout> ")

# Strip everything after the first dash
LAYOUT_NAME="${LAYOUT%%.*}"

#echo "DEBUG: Picked file: $LAYOUT"
#echo "DEBUG: Trimmed name: $LAYOUT_NAME"

# Run the selected layout
if [ -n "$LAYOUT_NAME" ]; then
    tmuxifier load-session "$LAYOUT_NAME"
fi

