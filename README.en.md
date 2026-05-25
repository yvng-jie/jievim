# jievim

A lightweight, smooth Neovim configuration optimized for **Frontend (React/Vue) + Python** development.

## Features

- ⚡ **Lightning Fast** — `lazy.nvim` with lazy loading, zero redundant plugins
- 🔧 **Full LSP** — TypeScript/React, Vue, Python, CSS, HTML, Emmet ready out of the box
- 🎯 **Lightweight File Explorer** — `oil.nvim` replaces traditional sidebar; edit directories like editing text
- 🏷️ **Smart Tagging** — Auto-close HTML/JSX/Vue tags (`nvim-ts-autotag`)
- 💬 **Quick Comment** — `gcc` to toggle comments
- ⌨️ **Key Hint** — `which-key.nvim` shows available keymaps after pressing `<leader>`
- 🔍 **Vivid Search** — Yellow highlighting for search results; Telescope auto-highlights after jump
- 📂 **Git Integration** — `gitsigns` inline git signs + `lazygit` terminal GUI

## Prerequisites

- [Neovim](https://neovim.io/) **v0.11.0+** (v0.12.2 recommended)
- [Git](https://git-scm.com/)
- [Nerd Fonts](https://www.nerdfonts.com/) (required for icons)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (used by Telescope search)

## Quick Start

```bash
# Backup your current config
mv ~/.config/nvim ~/.config/nvim.bak

# Clone the repository
git clone https://github.com/yvng-jie/jievim.git ~/.config/nvim

# Start Neovim (plugins will auto-install)
nvim
```

> Plugins are installed automatically on first launch. If GitHub HTTPS is unstable, SSH protocol is configured as fallback.

## 📋 Keymaps

### File Operations

| Key         | Action                                 |
| ----------- | -------------------------------------- |
| `<leader>w` | Save file                              |
| `<leader>q` | Close current buffer (or quit if last) |
| `<leader>e` | Open oil.nvim file explorer            |

### Search

| Key          | Action                    |
| ------------ | ------------------------- |
| `<leader>ff` | Telescope find files      |
| `<leader>fg` | Telescope live grep       |
| `<leader>fd` | Find files in current dir |
| `<leader>f.` | Live grep in current dir  |
| `<leader>fb` | Buffer list               |
| `<leader>fh` | Help tags                 |

### Code Intelligence

| Key          | Action              |
| ------------ | ------------------- |
| `gd`         | Go to definition    |
| `gr`         | Find references     |
| `K`          | Hover documentation |
| `<leader>rn` | Rename symbol       |
| `<leader>ca` | Code action         |
| `<leader>f`  | Format code         |
| `<leader>d`  | Show diagnostics    |

### Window & Buffer

| Key                | Action                         |
| ------------------ | ------------------------------ |
| `<C-h/j/k/l>`      | Navigate windows               |
| `<leader>bn/bp/bd` | Next / previous / close buffer |
| `jk`               | Exit insert mode               |

### Git

| Key          | Action       |
| ------------ | ------------ |
| `<leader>gg` | Open LazyGit |

### Folding

| Key          | Action                   |
| ------------ | ------------------------ |
| `<Tab>`      | Toggle fold under cursor |
| `<leader>zm` | Fold all                 |
| `<leader>zr` | Unfold all               |

### Terminal

| Key                | Action                   |
| ------------------ | ------------------------ |
| `<leader>tt`       | Toggle floating terminal |
| `<leader>t1/t2/t3` | Terminal 1/2/3           |

## 📦 Plugin List

| Category        | Plugins                                                |
| --------------- | ------------------------------------------------------ |
| Package Manager | `lazy.nvim`                                            |
| LSP             | `mason.nvim`, `mason-lspconfig`, `nvim-lspconfig`      |
| Completion      | `nvim-cmp` + `cmp-nvim-lsp`                            |
| Syntax          | `nvim-treesitter`                                      |
| Search          | `telescope.nvim` + `telescope-fzf-native`              |
| File Explorer   | `oil.nvim`                                             |
| UI              | `tokyonight.nvim`, `lualine.nvim`, `nvim-web-devicons` |
| Key Hints       | `which-key.nvim`                                       |
| Git             | `gitsigns.nvim`, `lazygit.nvim`                        |
| Terminal        | `toggleterm.nvim`                                      |
| Tags            | `nvim-ts-autotag`                                      |
| Comments        | `Comment.nvim`                                         |

## 🔧 Troubleshooting

```bash
:checkhealth          # Check environment
:Lazy check           # Check plugin updates
:TSInstallInfo        # View Treesitter parser status
:Mason                # Manage LSP servers
```

## 📜 License

MIT License. Free to fork and modify.

_Created by [yvng-jie](https://github.com/yvng-jie)_
