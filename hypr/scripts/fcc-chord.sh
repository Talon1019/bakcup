#!/bin/bash
# Alt+LShift -> Alt+RShift -> Enter chord launcher for fcc-claude.
# Usage: fcc-chord.sh arm | fire
FLAG="/tmp/fcc-chord-arm"
MAX_AGE=3

case "$1" in
  arm)  # Alt + Left Shift pressed: record the timestamp
    date +%s > "$FLAG"
    ;;
  fire) # Alt (+Shift) + Enter: launch only if armed recently
    now=$(date +%s)
    armed=$(cat "$FLAG" 2>/dev/null || echo 0)
    rm -f "$FLAG"
    if (( now - armed <= MAX_AGE )); then
      exec kitty -e fcc-claude
    fi
    ;;
esac
