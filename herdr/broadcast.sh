#!/bin/zsh
# Mirrors every key typed here to all panes of the focused workspace, or of all workspaces with "all". Esc closes.
scope="${1:-current}"

if [[ $scope == all ]]; then
  panes=(${(f)"$(herdr pane list | jq -r '.result.panes[].pane_id')"})
  where="ALL workspaces"
else
  ws=$(herdr workspace list | jq -r '.result.workspaces[] | select(.focused) | .workspace_id')
  panes=(${(f)"$(herdr pane list --workspace "$ws" | jq -r '.result.panes[].pane_id')"})
  where="workspace $ws"
fi

# Runs one herdr pane command on every pane at once, then waits so key order stays.
to_all() {
  local p
  for p in $panes; do herdr pane "$1" "$p" "$2" >/dev/null 2>&1 & done
  wait
}

stty_saved=$(stty -g)
trap 'stty "$stty_saved"' EXIT
stty raw -echo

print -n "Mirroring to ${#panes} panes in $where. Esc closes.\r\n> "

while read -r -k1 c; do
  case $c in
    $'\e')
      read -r -k1 -t 0.05 n || exit 0
      [[ $n == '[' ]] || continue
      read -r -k1 -t 0.05 n || continue
      case $n in
        A) to_all send-keys up ;;
        B) to_all send-keys down ;;
        C) to_all send-keys right ;;
        D) to_all send-keys left ;;
        Z) to_all send-keys shift+tab ;;
      esac
      ;;
    $'\r'|$'\n') to_all send-keys enter; print -n "\r\n> " ;;
    $'\t') to_all send-keys tab ;;
    $'\x7f'|$'\b') to_all send-keys backspace; print -n "\b \b" ;;
    [$'\x01'-$'\x1a'])
      letter=${(L)$(printf "\\x$(printf %x $(( #c + 64 )))")}
      to_all send-keys "ctrl+$letter"
      ;;
    *) to_all send-text "$c"; print -n -- "$c" ;;
  esac
done
