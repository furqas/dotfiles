#!/bin/bash

input=$(cat)
j() { jq -r "$1 // empty" <<<"$input"; }

c() { printf '\033[38;2;%sm' "$1"; }
R=$'\033[0m'
TEXT=$(c "180;192;192")
DIM=$(c "95;122;130")
CYAN=$(c "41;162;152")
BLUE=$(c "38;139;211")
VIOLET=$(c "109;113;196")
GREEN=$(c "132;153;0")
YELLOW=$(c "178;133;0")
RED=$(c "219;48;45")
SEP="${DIM} │ ${R}"

level_color() {
  local p=${1%.*}
  if [ "${p:-0}" -ge 80 ]; then printf '%s' "$RED"
  elif [ "${p:-0}" -ge 50 ]; then printf '%s' "$YELLOW"
  else printf '%s' "$GREEN"; fi
}

bar() {
  local p=${1%.*} width=10 filled
  filled=$(( (${p:-0} * width + 50) / 100 ))
  [ "$filled" -gt "$width" ] && filled=$width
  local out="" i
  for ((i = 0; i < width; i++)); do
    if [ "$i" -lt "$filled" ]; then out+="━"; else out+="${DIM}━"; fi
  done
  printf '%s%s%s' "$(level_color "$p")" "$out" "$R"
}

model=$(j '.model.display_name')
ctx=$(j '.context_window.used_percentage')
five=$(j '.rate_limits.five_hour.used_percentage')

parts=()
[ -n "$model" ] && parts+=("${VIOLET}󰚩 ${model}${R}")


if [ -n "$ctx" ]; then
  p=${ctx%.*}
  parts+=("${DIM}ctx${R} $(level_color "$p")${p}%${R}")
fi

if [ -n "$five" ]; then
  p=${five%.*}
  parts+=("${DIM}5h${R} $(bar "$p") ${TEXT}${p}%${R}")
fi

out=""
for i in "${!parts[@]}"; do
  [ "$i" -gt 0 ] && out+="$SEP"
  out+="${parts[$i]}"
done
printf '%s\n' "$out"
