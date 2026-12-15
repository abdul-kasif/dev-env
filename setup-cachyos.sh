#!/usr/bin/env bash
set -euo pipefail

echo "==> 1. Installing packages via pacman..."
sudo pacman -Syu --needed \
  ghostty \
  zsh \
  zsh-syntax-highlighting \
  zsh-autosuggestions \
  starship \
  tmux \
  neovim \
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

BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
echo "==> Starting Catppuccin Mocha Terminal Environment Setup..."
echo "==> Existing configs (if any) will be backed up to: $BACKUP_DIR"

backup_if_exists() {
  local target="$1"
  if [ -e "$target" ]; then
    mkdir -p "$BACKUP_DIR"
    cp -r "$target" "$BACKUP_DIR/"
  fi
}

# 1. Create required directories
mkdir -p \
  "$HOME/.config/ghostty" \
  "$HOME/.config/eza" \
  "$HOME/.config/lazygit" \
  "$HOME/.config/lazydocker" \
  "$HOME/.config/nvim/lua/plugins" \
  "$HOME/.config/nvim/lua/config"

# 2. Ghostty (~/.config/ghostty/config)
echo "==> Writing Ghostty configuration..."
backup_if_exists "$HOME/.config/ghostty/config"
cat <<'EOF' >"$HOME/.config/ghostty/config"
# Font: FiraCode Nerd Font SemiBold (size 13) + Coding Ligatures
font-family = "FiraCode Nerd Font"
font-style = "SemiBold"
font-style-bold = "Bold"
font-style-italic = "SemiBold Italic"
font-style-bold-italic = "Bold Italic"
font-size = 13

# Window: Maximized, borderless, clean padding (8x6)
maximize = true
window-decoration = false
window-padding-x = 8
window-padding-y = 6
window-padding-balance = false
background-opacity = 1.0
confirm-close-surface = false

# Cursor: Solid non-blinking block everywhere
cursor-style = block
cursor-style-blink = true
shell-integration-features = no-cursor

# Scrollback (10,000 lines * ~250 bytes/line)
scrollback-limit = 2500000

# Catppuccin Mocha Palette
background = #1e1e2e
foreground = #cdd6f4
cursor-color = #f5e0dc
cursor-text = #1e1e2e
selection-background = #f5e0dc
selection-foreground = #1e1e2e

# Normal Colors
palette = 0=#45475a
palette = 1=#f38ba8
palette = 2=#a6e3a1
palette = 3=#f9e2af
palette = 4=#89b4fa
palette = 5=#f5c2e7
palette = 6=#94e2d5
palette = 7=#bac2de

# Bright Colors
palette = 8=#585b70
palette = 9=#f38ba8
palette = 10=#a6e3a1
palette = 11=#f9e2af
palette = 12=#89b4fa
palette = 13=#f5c2e7
palette = 14=#94e2d5
palette = 15=#a6adc8

# Indexed Colors (Peach & Rosewater)
palette = 16=#fab387
palette = 17=#f5e0dc
EOF

# 3. Zsh (~/.zshrc)
echo "==> Writing Zsh configuration..."
backup_if_exists "$HOME/.zshrc"
cat <<'EOF' >"$HOME/.zshrc"
# Path & SSH Agent configuration
export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"

# Oh My Zsh directory (CachyOS / Arch path)
export ZSH="/usr/share/oh-my-zsh"
ZSH_THEME=""
plugins=(git sudo extract docker)
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# Default editor
export EDITOR=nvim
export VISUAL=nvim

# Modern CLI tool integrations
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v fzf >/dev/null && source <(fzf --zsh)

# Catppuccin Mocha - bat, eza, and fzf
export BAT_THEME="Catppuccin Mocha"
export EZA_CONFIG_DIR="$HOME/.config/eza"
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

# System Zsh plugins (must stay at the bottom)
[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[ -x "$HOME/.local/bin/mise" ] && eval "$("$HOME/.local/bin/mise" activate zsh)"
EOF

# 4. Starship (~/.config/starship.toml)
echo "==> Writing Starship configuration..."
backup_if_exists "$HOME/.config/starship.toml"
cat <<'EOF' >"$HOME/.config/starship.toml"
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
"Documents" = "   "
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

# 5. tmux (~/.tmux.conf)
echo "==> Writing tmux configuration..."
backup_if_exists "$HOME/.tmux.conf"
cat <<'EOF' >"$HOME/.tmux.conf"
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

# LazyVim / Neovim + Ghostty compatibility
set -sg escape-time 10
set -g focus-events on
set -g default-terminal "tmux-256color"
set -as terminal-features ",xterm-ghostty:RGB,xterm-256color:RGB"
set -s extended-keys on
set -g allow-passthrough on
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
set -g status-position bottom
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

# 6. LazyVim / Neovim Plugins & Options
echo "==> Writing Neovim (LazyVim) colorscheme, top pill bar, and options..."
backup_if_exists "$HOME/.config/nvim/lua/plugins/colorscheme.lua"
cat <<'EOF' >"$HOME/.config/nvim/lua/plugins/colorscheme.lua"
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      styles = {
        comments = { "italic" },
        conditionals = { "bold" },
        keywords = { "bold" },
        functions = {},
      },
      auto_integrations = true,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-nvim",
    },
  },
}
EOF

backup_if_exists "$HOME/.config/nvim/lua/plugins/ui.lua"
cat <<'EOF' >"$HOME/.config/nvim/lua/plugins/ui.lua"
return {
  {
    "akinsho/bufferline.nvim",
    enabled = false,
  },
  {
    "nvim-lualine/lualine.nvim",
    init = function()
      vim.opt.laststatus = 0
      vim.opt.cmdheight = 0
      -- Render lualine on Row 1 (tabline) and reserve Row 2 (winbar) as a clean empty spacer
      vim.opt.showtabline = 2
      vim.opt.winbar = " "
    end,
    opts = function(_, opts)
      local C = require("catppuccin.palettes").get_palette("mocha")
      -- Make the Row 2 spacer completely invisible (#1e1e2e)
      vim.api.nvim_set_hl(0, "WinBar", { bg = C.base })
      vim.api.nvim_set_hl(0, "WinBarNC", { bg = C.base })

      local sleek_pills = {
        normal = {
          a = { bg = C.surface0, fg = C.blue, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        insert = {
          a = { bg = C.surface0, fg = C.green, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        visual = {
          a = { bg = C.surface0, fg = C.mauve, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        replace = {
          a = { bg = C.surface0, fg = C.red, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        command = {
          a = { bg = C.surface0, fg = C.peach, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        inactive = {
          a = { bg = C.base, fg = C.overlay0 },
          b = { bg = C.base, fg = C.overlay0 },
          c = { bg = C.base, fg = C.overlay0 },
        },
      }

      local gap = {
        function()
          return " "
        end,
        color = { bg = C.base },
        padding = 0,
      }

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = sleek_pills,
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
      })

      local top_bar = {
        lualine_a = {
          { "mode", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_b = {
          { "branch", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" },
            color = { fg = C.subtext1, bg = C.base },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
          },
        },
        lualine_y = {
          { "filetype", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_z = {
          { "location", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
        },
      }

      opts.tabline = top_bar
      opts.winbar = {}
      opts.inactive_winbar = {}
      opts.sections = {}
      opts.inactive_sections = {}
    end,
  },
}
EOF

# Ensure solid block cursor in all Neovim modes (appends safely if not already present)
OPTIONS_FILE="$HOME/.config/nvim/lua/config/options.lua"
touch "$OPTIONS_FILE"
if ! grep -q "guicursor" "$OPTIONS_FILE"; then
  echo 'vim.opt.guicursor = "n-v-c-i:block"' >>"$OPTIONS_FILE"
fi

# 7. eza (~/.config/eza/theme.yml)
echo "==> Writing eza Catppuccin Mocha theme..."
backup_if_exists "$HOME/.config/eza/theme.yml"
cat <<'EOF' >"$HOME/.config/eza/theme.yml"
colourful: true

filekinds:
  normal: {foreground: "#cdd6f4"}
  directory: {foreground: "#89b4fa"}
  symlink: {foreground: "#94e2d5"}
  pipe: {foreground: "#7f849c"}
  block_device: {foreground: "#eba0ac"}
  char_device: {foreground: "#eba0ac"}
  socket: {foreground: "#585b70"}
  special: {foreground: "#cba6f7"}
  executable: {foreground: "#a6e3a1"}
  mount_point: {foreground: "#74c7ec"}

perms:
  user_read: {foreground: "#cdd6f4"}
  user_write: {foreground: "#f9e2af"}
  user_execute_file: {foreground: "#a6e3a1"}
  user_execute_other: {foreground: "#a6e3a1"}
  group_read: {foreground: "#bac2de"}
  group_write: {foreground: "#f9e2af"}
  group_execute: {foreground: "#a6e3a1"}
  other_read: {foreground: "#a6adc8"}
  other_write: {foreground: "#f9e2af"}
  other_execute: {foreground: "#a6e3a1"}
  special_user_file: {foreground: "#cba6f7"}
  special_other: {foreground: "#585b70"}
  attribute: {foreground: "#a6adc8"}

size:
  major: {foreground: "#a6adc8"}
  minor: {foreground: "#94e2d5"}
  number_byte: {foreground: "#cdd6f4"}
  number_kilo: {foreground: "#bac2de"}
  number_mega: {foreground: "#89b4fa"}
  number_giga: {foreground: "#cba6f7"}
  number_huge: {foreground: "#f38ba8"}
  unit_byte: {foreground: "#a6adc8"}
  unit_kilo: {foreground: "#89b4fa"}
  unit_mega: {foreground: "#cba6f7"}
  unit_giga: {foreground: "#f38ba8"}
  unit_huge: {foreground: "#f38ba8"}

users:
  user_you: {foreground: "#cdd6f4"}
  user_root: {foreground: "#f38ba8"}
  user_other: {foreground: "#cba6f7"}
  group_yours: {foreground: "#bac2de"}
  group_other: {foreground: "#7f849c"}
  group_root: {foreground: "#f38ba8"}

links:
  normal: {foreground: "#94e2d5"}
  multi_link_file: {foreground: "#89b4fa"}

git:
  new: {foreground: "#a6e3a1"}
  modified: {foreground: "#f9e2af"}
  deleted: {foreground: "#f38ba8"}
  renamed: {foreground: "#94e2d5"}
  typechange: {foreground: "#f5c2e7"}
  ignored: {foreground: "#7f849c"}
  conflicted: {foreground: "#eba0ac"}

git_repo:
  branch_main: {foreground: "#cdd6f4"}
  branch_other: {foreground: "#cba6f7"}
  git_clean: {foreground: "#a6e3a1"}
  git_dirty: {foreground: "#eba0ac"}

security_context:
  colon: {foreground: "#7f849c"}
  user: {foreground: "#bac2de"}
  role: {foreground: "#cba6f7"}
  typ: {foreground: "#585b70"}
  range: {foreground: "#cba6f7"}

file_type:
  image: {foreground: "#f9e2af"}
  video: {foreground: "#f38ba8"}
  music: {foreground: "#a6e3a1"}
  lossless: {foreground: "#94e2d5"}
  crypto: {foreground: "#585b70"}
  document: {foreground: "#cdd6f4"}
  compressed: {foreground: "#f5c2e7"}
  temp: {foreground: "#eba0ac"}
  compiled: {foreground: "#74c7ec"}
  build: {foreground: "#585b70"}
  source: {foreground: "#89b4fa"}

punctuation: {foreground: "#7f849c"}
date: {foreground: "#f9e2af"}
inode: {foreground: "#a6adc8"}
blocks: {foreground: "#9399b2"}
header: {foreground: "#cdd6f4"}
octal: {foreground: "#94e2d5"}
flags: {foreground: "#cba6f7"}
symlink_path: {foreground: "#94e2d5"}
control_char: {foreground: "#74c7ec"}
broken_symlink: {foreground: "#f38ba8"}
broken_path_overlay: {foreground: "#585b70"}
EOF

# 8. lazygit & lazydocker
echo "==> Writing lazygit & lazydocker Catppuccin Mocha configs..."
backup_if_exists "$HOME/.config/lazygit/config.yml"
cat <<'EOF' >"$HOME/.config/lazygit/config.yml"
gui:
  nerdFontsVersion: "3"
  theme:
    activeBorderColor:
      - '#89b4fa'
      - bold
    inactiveBorderColor:
      - '#a6adc8'
    optionsTextColor:
      - '#89b4fa'
    selectedLineBgColor:
      - '#313244'
    cherryPickedCommitBgColor:
      - '#45475a'
    cherryPickedCommitFgColor:
      - '#89b4fa'
    unstagedChangesColor:
      - '#f38ba8'
    defaultFgColor:
      - '#cdd6f4'
    searchingActiveBorderColor:
      - '#f9e2af'
  authorColors:
    '*': '#b4befe'
EOF

backup_if_exists "$HOME/.config/lazydocker/config.yml"
cat <<'EOF' >"$HOME/.config/lazydocker/config.yml"
gui:
  theme:
    activeBorderColor:
      - '#89b4fa'
      - bold
    inactiveBorderColor:
      - '#a6adc8'
    optionsTextColor:
      - '#89b4fa'
    selectedLineBgColor:
      - '#313244'
    defaultFgColor:
      - '#cdd6f4'
EOF

# 9. bat Catppuccin Mocha theme
if command -v bat >/dev/null; then
  echo "==> Installing bat Catppuccin Mocha theme..."
  BAT_THEME_DIR="$(bat --config-dir)/themes"
  mkdir -p "$BAT_THEME_DIR"
  if curl -fsSL "https://raw.githubusercontent.com/catppuccin/bat/main/themes/Catppuccin%20Mocha.tmTheme" -o "$BAT_THEME_DIR/Catppuccin Mocha.tmTheme"; then
    bat cache --build
  else
    echo "    Warning: Could not download bat theme (check internet connection)."
  fi
fi

# 10. Reload tmux if currently running
if command -v tmux >/dev/null && tmux info >/dev/null 2>&1; then
  tmux source-file "$HOME/.tmux.conf"
  echo "==> Reloaded running tmux session."
fi

echo "==> Setup complete! Open Ghostty (or run 'source ~/.zshrc') to enjoy your environment."
