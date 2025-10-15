#!/usr/bin/env bash

layout_dir="$HOME/.tmuxifier/layouts"

layout=$(ls "$layout_dir" | fzf --prompt="Delete a layout: ")

if [[ -n $layout ]];  then
  rm $layout_dir/$layout
  exit 0
fi
