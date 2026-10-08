#!/bin/bash
# Claude Code status line
# Shows: model, current directory, and current context/rate-limit usage.

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // empty')
dir=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
dir_name=$(basename "$dir" 2>/dev/null)

used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

five=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
week=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')

# Dim colors for terminal (ANSI-C quoting so the variables hold the actual
# escape byte, not the literal backslash text — required so the codes still
# render correctly when passed through printf '%s' as a data argument below)
DIM=$'\033[2m'
CYAN=$'\033[2;36m'
YELLOW=$'\033[2;33m'
ORANGE=$'\033[2;38;5;208m'
RED=$'\033[2;31m'
RESET=$'\033[0m'

# Pick a color for a usage percentage: >90% red, >80% orange, else yellow.
color_for_pct() {
  local pct="$1"
  if awk -v p="$pct" 'BEGIN { exit !(p > 90) }'; then
    printf '%s' "$RED"
  elif awk -v p="$pct" 'BEGIN { exit !(p > 80) }'; then
    printf '%s' "$ORANGE"
  else
    printf '%s' "$YELLOW"
  fi
}

usage_parts=()
if [ -n "$used" ]; then
  usage_parts+=("$(color_for_pct "$used")$(printf 'ctx:%.0f%%' "$used")${RESET}")
fi
if [ -n "$five" ]; then
  usage_parts+=("$(color_for_pct "$five")$(printf '5h:%.0f%%' "$five")${RESET}")
fi
if [ -n "$week" ]; then
  usage_parts+=("$(color_for_pct "$week")$(printf '7d:%.0f%%' "$week")${RESET}")
fi

usage=""
if [ ${#usage_parts[@]} -gt 0 ]; then
  usage=$(printf '%s ' "${usage_parts[@]}")
  usage=${usage% }
fi

printf "${CYAN}%s${RESET} ${DIM}%s${RESET}" "$model" "$dir_name"
if [ -n "$usage" ]; then
  printf " %s" "$usage"
fi
printf "\n"
