#!/usr/bin/env bash
set -euo pipefail

echo "==> 1. Installing packages via pacman..."
sudo pacman -Syu --needed --noconfirm \
  alacritty \
  zsh \
  zsh-syntax-highlighting \
  zsh-autosuggestions \
  starship \
  tmux \
  neovim \
  zed \
  ttf-firacode-nerd \
  ttf-meslo-nerd \
  ttf-fantasque-nerd \
  ripgrep \
  fd \
  bat \
  eza \
  fzf \
  zoxide \
  lazygit \
  lazydocker \
  go-task \
  gcc \
  make \
  unzip \
  wl-clipboard \
  git

echo "==> 2. Creating required directories..."
mkdir -p \
  "$HOME/.config/alacritty" \
  "$HOME/.config/nvim/lua/plugins" \
  "$HOME/.config/zed" \
  "$HOME/bin" \
  "$HOME/.local/bin"

echo "==> 3. Writing Alacritty configuration (~/.config/alacritty/alacritty.toml)..."
cat << 'EOF' > "$HOME/.config/alacritty/alacritty.toml"
[general]
working_directory = "None"
live_config_reload = true

[env]
TERM = "xterm-256color"
WINIT_X11_SCALE_FACTOR = "1.0"

[window]
dimensions = { columns = 100, lines = 30 }
dynamic_padding = false
decorations = "Full"
opacity = 0.8
title = "Alacritty@CachyOS"
class = { instance = "Alacritty", general = "Alacritty" }
decorations_theme_variant = "Dark"
padding = { x = 0, y = 0 }

[scrolling]
history = 10000
multiplier = 3

[font]
normal = { family = "FiraCode Nerd Font", style = "SemiBold" }
bold = { family = "FiraCode Nerd Font", style = "Bold" }
italic = { family = "FiraCode Nerd Font", style = "Italic" }
bold_italic = { family = "FiraCode Nerd Font", style = "Bold Italic" }
size = 13.0

[colors]
draw_bold_text_with_bright_colors = true

[colors.primary]
background = "0x1E1E2E"
foreground = "0xCDD6F4"
dim_foreground = "0x7F849C"
bright_foreground = "0xCDD6F4"

[colors.cursor]
text = "0x1E1E2E"
cursor = "0xF5E0DC"

[colors.vi_mode_cursor]
text = "0x1E1E2E"
cursor = "0xB4BEFE"

[colors.selection]
text = "0x1E1E2E"
background = "0xF5E0DC"

[colors.normal]
black = "0x45475A"
red = "0xF38BA8"
green = "0xA6E3A1"
yellow = "0xF9E2AF"
blue = "0x89B4FA"
magenta = "0xF5C2E7"
cyan = "0x94E2D5"
white = "0xBAC2DE"

[colors.bright]
black = "0x585B70"
red = "0xF38BA8"
green = "0xA6E3A1"
yellow = "0xF9E2AF"
blue = "0x89B4FA"
magenta = "0xF5C2E7"
cyan = "0x94E2D5"
white = "0xA6ADC8"

[selection]
semantic_escape_chars = ",│`|:\"' ()[]{}<>\t"
save_to_clipboard = true

[cursor]
style = { shape = "Beam", blinking = "On" }
unfocused_hollow = true
thickness = 0.15

[mouse]
hide_when_typing = true
bindings = [
  { mouse = "Middle", mods = "None", action = "PasteSelection" },
]

[terminal]
shell = { program = "/usr/bin/zsh" }

[keyboard]
bindings = [
  { key = "Paste", mods = "None", action = "Paste" },
  { key = "Copy", mods = "None", action = "Copy" },
  { key = "L", mods = "Control", action = "ClearLogNotice" },
  { key = "L", mods = "Control", mode = "~Vi", chars = "\f" },
  { key = "PageUp", mods = "Shift", mode = "~Alt", action = "ScrollPageUp" },
  { key = "PageDown", mods = "Shift", mode = "~Alt", action = "ScrollPageDown" },
  { key = "Home", mods = "Shift", mode = "~Alt", action = "ScrollToTop" },
  { key = "End", mods = "Shift", mode = "~Alt", action = "ScrollToBottom" },
  { key = "V", mods = "Control|Shift", action = "Paste" },
  { key = "C", mods = "Control|Shift", action = "Copy" },
  { key = "F", mods = "Control|Shift", action = "SearchForward" },
  { key = "B", mods = "Control|Shift", action = "SearchBackward" },
  { key = "C", mods = "Control|Shift", mode = "Vi", action = "ClearSelection" },
  { key = "Key0", mods = "Control", action = "ResetFontSize" },
]
EOF

echo "==> 4. Writing Starship configuration (~/.config/starship.toml)..."
cat << 'EOF' > "$HOME/.config/starship.toml"
add_newline = true
command_timeout = 1000

format = """
[╭─](bold #585B70)\
$os\
$directory\
$git_branch\
$git_status\
$conda\
$python\
$rust\
$nodejs\
$golang\
$docker_context\
$fill\
$cmd_duration\
$time
[╰─](bold #585B70)$character"""

[fill]
symbol = " "

[character]
success_symbol = "[❯](bold #A6E3A1)"
error_symbol = "[❯](bold #F38BA8)"
vimcmd_symbol = "[❮](bold #B4BEFE)"

[os]
disabled = false
style = "bold #74C7EC"
format = "[$symbol ]($style)"

[os.symbols]
Arch = ""
CachyOS = ""
Linux = ""

[directory]
style = "bold #89B4FA"
format = "[$path]($style)[$read_only]($read_only_style) "
truncation_length = 3
truncation_symbol = "…/"
read_only = " "
read_only_style = "bold #F38BA8"

[directory.substitutions]
"Documents" = "󰈙 "
"Downloads" = " "
"Music" = " "
"Pictures" = " "

[git_branch]
symbol = " "
style = "bold #CBA6F7"
format = "on [$symbol$branch(:$remote_branch)]($style) "

[git_status]
style = "bold #F9E2AF"
format = '([\[$all_status$ahead_behind\]]($style) )'
conflicted = "⚡"
ahead = "⇡${count}"
behind = "⇣${count}"
diverged = "⇕⇡${ahead_count}⇣${behind_count}"
untracked = "?${count}"
stashed = "📦"
modified = "!${count}"
staged = "+${count}"
renamed = "»${count}"
deleted = "✘${count}"

[conda]
symbol = "🅒 "
style = "bold #A6E3A1"
format = "via [$symbol$environment]($style) "
ignore_base = false

[python]
symbol = " "
style = "bold #F9E2AF"
format = "via [$symbol$pyenv_prefix($version )]($style)"

[rust]
symbol = " "
style = "bold #FAB387"
format = "via [$symbol($version )]($style)"

[nodejs]
symbol = " "
style = "bold #A6E3A1"
format = "via [$symbol($version )]($style)"

[golang]
symbol = " "
style = "bold #94E2D5"
format = "via [$symbol($version )]($style)"

[docker_context]
symbol = " "
style = "bold #89B4FA"
format = "via [$symbol$context]($style) "

[cmd_duration]
min_time = 2000
style = "bold #FAB387"
format = "   [$duration]($style) "

[time]
disabled = false
time_format = "%H:%M"
style = "bold #6C7086"
format = "[$time]($style)"
EOF

echo "==> 5. Writing Zsh configuration (~/.zshrc)..."
cat << 'EOF' > "$HOME/.zshrc"
# Path & SSH Agent configuration
export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"

# Use CachyOS's pre-installed Oh My Zsh directory
export ZSH="/usr/share/oh-my-zsh"
ZSH_THEME=""
plugins=(git sudo extract docker)
source "$ZSH/oh-my-zsh.sh"

# Default editor
export EDITOR=nvim
export VISUAL=nvim

# Modern CLI tool integrations
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# Better fzf defaults using fd, bat, and Catppuccin Mocha colors
export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a \
--multi"

# Aliases
alias ls="eza --icons --group-directories-first"
alias ll="eza -la --icons --group-directories-first --git"
alias lt="eza --tree --level=2 --icons"
alias cat="bat --paging=never"
alias lg="lazygit"
alias ld="lazydocker"
alias ts="~/.tmux-sessionizer"
alias task="go-task"

# Catppuccin Mocha - Zsh Syntax Highlighting
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#a6e3a1,underline'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#a6e3a1,underline'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#a6e3a1,underline'
ZSH_HIGHLIGHT_STYLES[path]='bold'
ZSH_HIGHLIGHT_STYLES[path_pathseparator]=''
ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]=''
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[command-substitution]='none'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[process-substitution]='none'
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='none'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[assign]='none'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#6c7086,bold'
ZSH_HIGHLIGHT_STYLES[named-fd]='none'
ZSH_HIGHLIGHT_STYLES[numeric-fd]='none'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#a6e3a1'

# Catppuccin Mocha - Zsh Autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Pacman-installed Zsh plugins (must stay at the very bottom)
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
EOF

echo "==> 6. Writing Tmux configuration (~/.tmux.conf)..."
cat << 'EOF' > "$HOME/.tmux.conf"
# Enable mouse support and vi copy-mode
set -g mouse on
setw -g mode-keys vi

# Prefix: Alt+q
set -g prefix M-q
unbind C-b
bind M-q send-prefix

set -g default-shell /bin/zsh

# Wayland clipboard integration
set -s copy-command 'wl-copy'
bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'wl-copy'
bind-key -T copy-mode-vi Enter send-keys -X copy-pipe-and-cancel 'wl-copy'
bind-key -T copy-mode-vi MouseDragEnd1Pane send-keys -X copy-pipe-and-cancel 'wl-copy'

# 1-based indexing & auto-renumbering
set -g base-index 1
set -g pane-base-index 1
set-window-option -g pane-base-index 1
set-option -g renumber-windows on

# LazyVim / Neovim compatibility
set -sg escape-time 10
set -g focus-events on
set -g default-terminal "tmux-256color"
set -ag terminal-overrides ",xterm-256color:RGB"
set -g history-limit 50000

# Quick reload (Alt+q then r)
bind r source-file ~/.tmux.conf \; display-message "tmux.conf reloaded!"

# ==========================================
# Catppuccin Mocha Status Bar & Pane Styling
# ==========================================
thm_bg="#1e1e2e"
thm_fg="#cdd6f4"
thm_surface0="#313244"
thm_surface1="#45475a"
thm_overlay0="#6c7086"
thm_blue="#89b4fa"
thm_mauve="#cba6f7"
thm_green="#a6e3a1"
thm_peach="#fab387"
thm_red="#f38ba8"

set -g status on
set -g status-position top
set -g status-justify left
set -g status-interval 5
set -g status-style "bg=${thm_bg},fg=${thm_fg}"
set -g status-left-length 100
set -g status-right-length 100
set -g pane-border-style "fg=${thm_surface1}"
set -g pane-active-border-style "fg=${thm_mauve}"
set -g message-style "bg=${thm_surface0},fg=${thm_mauve},bold"
set -g mode-style "bg=${thm_surface1},fg=${thm_fg},bold"

set -g status-left "#{?client_prefix,#[fg=${thm_peach} bg=${thm_bg}]#[fg=${thm_bg} bg=${thm_peach} bold]  #S #[fg=${thm_peach} bg=${thm_bg}] ,#[fg=${thm_green} bg=${thm_bg}]#[fg=${thm_bg} bg=${thm_green} bold]  #S #[fg=${thm_green} bg=${thm_bg}] }"
setw -g window-status-format "#[fg=${thm_surface0},bg=${thm_bg}]#[fg=${thm_fg},bg=${thm_surface0}] #I:#W #[fg=${thm_surface0},bg=${thm_bg}]"
setw -g window-status-separator " "
setw -g window-status-current-format "#[fg=${thm_blue},bg=${thm_bg}]#[fg=${thm_bg},bg=${thm_blue},bold] #I:#W #[fg=${thm_blue},bg=${thm_bg}]"
set -g status-right "#[fg=${thm_surface0},bg=${thm_bg}]#[fg=${thm_fg},bg=${thm_surface0}]  #{b:pane_current_path} #[fg=${thm_surface0},bg=${thm_bg}] #[fg=${thm_mauve},bg=${thm_bg}]#[fg=${thm_bg},bg=${thm_mauve},bold]  %H:%M #[fg=${thm_mauve},bg=${thm_bg}]"
EOF

echo "==> 7. Writing ~/.tmux-sessionizer script..."
cat << 'EOF' > "$HOME/.tmux-sessionizer"
#!/usr/bin/env bash
SCRIPT_NAME="tmux-sessionizer"

usage() {
  echo "Usage: $SCRIPT_NAME [OPTIONS] [session_name]"
  echo "Options:"
  echo "  -l, --list     List all tmux sessions"
  echo "  -d, --delete   Delete a session"
  echo "  -h, --help     Show this help message"
  exit 1
}

check_tmux_installed() {
  if ! command -v tmux &>/dev/null; then
    echo "Error: tmux is not installed! Install with: sudo pacman -S tmux"
    exit 1
  fi
}

check_zsh_installed() {
  if ! command -v zsh &>/dev/null; then
    echo "Error: zsh is not installed! Install with: sudo pacman -S zsh"
    exit 1
  fi
}

list_sessions() {
  echo "Available tmux sessions:"
  tmux list-sessions 2>/dev/null || echo "No sessions found"
  exit 0
}

delete_session() {
  local session_name="$1"
  if [ -z "$session_name" ]; then
    read -r -p "Enter session name to delete: " session_name
  fi
  if tmux has-session -t "$session_name" 2>/dev/null; then
    echo "Deleting session '$session_name'..."
    tmux kill-session -t "$session_name"
    echo "Session '$session_name' deleted."
  else
    echo "Session '$session_name' does not exist."
    exit 1
  fi
}

manage_session() {
  local session_name="$1"
  if tmux has-session -t "$session_name" 2>/dev/null; then
    echo "Session '$session_name' already exists. Attaching..."
    tmux set-option -t "$session_name" default-shell /bin/zsh
  else
    echo "Creating new session '$session_name' with zsh..."
    tmux new-session -d -s "$session_name" -n "terminal" -c "$HOME" -e SHELL=/bin/zsh
    tmux set-option -t "$session_name" default-shell /bin/zsh

    local mamba_cmd=""
    if [ -d "$HOME/.miniforge3/envs/$session_name" ]; then
      mamba_cmd="mamba activate $session_name && clear"
    fi

    if [ -n "$mamba_cmd" ]; then
      tmux send-keys -t "$session_name:terminal" "$mamba_cmd" C-m
    fi

    tmux new-window -t "$session_name" -n "nvim"
    if [ -n "$mamba_cmd" ]; then
      tmux send-keys -t "$session_name:nvim" "$mamba_cmd" C-m
    fi

    tmux new-window -t "$session_name" -n "nvim2"
    if [ -n "$mamba_cmd" ]; then
      tmux send-keys -t "$session_name:nvim2" "$mamba_cmd" C-m
    fi

    tmux new-window -t "$session_name" -n "scratch"
    if [ -n "$mamba_cmd" ]; then
      tmux send-keys -t "$session_name:scratch" "$mamba_cmd" C-m
    fi
  fi

  tmux select-window -t "$session_name:1"
  if [ -n "$TMUX" ]; then
    tmux switch-client -t "$session_name"
  else
    tmux attach-session -t "$session_name"
  fi
}

case "${1:-}" in
  -h | --help)
    usage
    ;;
  -l | --list)
    list_sessions
    ;;
  -d | --delete)
    check_tmux_installed
    check_zsh_installed
    delete_session "${2:-}"
    ;;
  "")
    check_tmux_installed
    check_zsh_installed
    echo "Available tmux sessions:"
    tmux list-sessions 2>/dev/null || echo "No sessions found"
    echo
    read -r -p "Enter session name: " session_name
    if [ -z "$session_name" ] || [[ ! "$session_name" =~ ^[a-zA-Z0-9_-]+$ ]]; then
      echo "Error: Invalid or empty session name!"
      exit 1
    fi
    manage_session "$session_name"
    ;;
  *)
    check_tmux_installed
    check_zsh_installed
    session_name="$1"
    if [[ ! "$session_name" =~ ^[a-zA-Z0-9_-]+$ ]]; then
      echo "Error: Invalid session name!"
      exit 1
    fi
    manage_session "$session_name"
    ;;
esac
EOF
chmod +x "$HOME/.tmux-sessionizer"

echo "==> 8. Installing LazyVim with Catppuccin Mocha..."
if [ ! -f "$HOME/.config/nvim/lua/config/lazy.lua" ]; then
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak.$(date +%s)" 2>/dev/null || true
  git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"
  rm -rf "$HOME/.config/nvim/.git"
fi

mkdir -p "$HOME/.config/nvim/lua/plugins"
cat << 'EOF' > "$HOME/.config/nvim/lua/plugins/colorscheme.lua"
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = {
        transparent = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
EOF

echo "==> 9. Writing Zed configuration (~/.config/zed/settings.json)..."
cat << 'EOF' > "$HOME/.config/zed/settings.json"
{
  "theme": {
    "mode": "dark",
    "light": "Catppuccin Latte",
    "dark": "Catppuccin Mocha"
  },
  "icon_theme": "Catppuccin Mocha",
  "buffer_font_family": "FiraCode Nerd Font",
  "buffer_font_size": 14,
  "buffer_font_weight": 600,
  "buffer_font_features": {
    "calt": true
  },
  "ui_font_family": "FiraCode Nerd Font",
  "ui_font_size": 14,
  "vim_mode": true,
  "relative_line_numbers": true,
  "cursor_blink": true,
  "tab_size": 4,
  "format_on_save": "on",
  "auto_install_extensions": {
    "catppuccin": true,
    "catppuccin-icons": true,
    "toml": true,
    "dockerfile": true
  },
  "terminal": {
    "shell": {
      "program": "/usr/bin/zsh"
    },
    "font_family": "FiraCode Nerd Font",
    "font_size": 13,
    "env": {
      "TERM": "xterm-256color"
    }
  }
}
EOF

echo "==> 10. Configuring Micromamba prompt (if installed)..."
if command -v micromamba &>/dev/null; then
  micromamba config set changeps1 false
fi

echo "==> 11. Setting default shell to Zsh..."
if [ "$SHELL" != "/usr/bin/zsh" ]; then
  chsh -s /usr/bin/zsh
fi

echo "Done! Log out and back in for default shell changes, and launch 'nvim' and 'zed' once to finish plugin/extension downloads."
