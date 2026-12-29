#!/bin/sh
printf '\033c\033]0;%s\a' Chessblem
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Chessblem.x86_64" "$@"
