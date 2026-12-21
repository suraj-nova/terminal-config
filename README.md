# terminal-config

My terminal setup, ready to install on any Mac or Linux machine.

## Install

```sh
git clone https://github.com/suraj-nova/terminal-config.git
cd terminal-config && ./install.sh
```

Existing files that differ are saved as `<name>.bak` first.

## herdr

herdr is a terminal multiplexer for coding agents. Files go to `~/.config/herdr/`.

- `config.toml`: gruvbox theme, symbol status indicators, toasts inside herdr, a two-line agent sidebar (state, machine, workspace, tab; then pane name and agent).
- `broadcast.sh`: mirrors every key you type to all panes. `prefix+shift+e` = panes of the focused workspace, `prefix+shift+a` = all workspaces. Esc closes. Needs `zsh` and `jq`.
- Claude Code integration (agent state in the sidebar) is installed by herdr itself, not by this repo.

## Ghostty

`ghostty/config.ghostty` goes to `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` on macOS, `~/.config/ghostty/config` elsewhere. Restart Ghostty after installing.

- `font-codepoint-map`: draws ◻ ◼ ◽ ◾ ✔ with Menlo. Without it, the Claude Code task list inside herdr sometimes showed bars instead of boxes and "4" instead of ✔ (a symbol font was picked as fallback).
