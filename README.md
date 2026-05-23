# jievim

A clean, efficient, and stable Neovim configuration optimized for modern Web development (TypeScript/Next.js).

## Overview

**jievim** is a carefully curated Neovim setup designed for developers who value stability and performance. It strips away the "dependency hell" often found in complex configurations, focusing on a pure, reliable coding experience.

## Features

* **Web-Optimized**: Pre-configured support for TypeScript, TSX, JavaScript, and Next.js.
* **Stable & Reliable**: Uses native indent-based folding to ensure you never run into "E490: No fold found" errors.
* **Lightning Fast**: Built on \`lazy.nvim\` for an optimized, minimal startup time.
* **Zero Bloat**: Contains only the essential tools needed for productive daily coding.

## Prerequisites

* [Neovim](https://neovim.io/) (v0.10.0 or higher)
* [Git](https://git-scm.com/)
* [Nerd Fonts](https://www.nerdfonts.com/) (recommended for icons)

## Quick Start

1. **Backup your current configuration:**

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```
   
2. **Clone the repository:**
	
	```bash
	git clone https://github.com/yvng-jie/jievim.git ~/.config/nvim
	```
	
```bash
nvim
```

> *Note: Lazy.nvim will automatically trigger plugin installation on the first launch.*

## 📂 Key Plugins

- **Package Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim)
- **LSP & Completion**: `nvim-lspconfig`, `nvim-cmp`
- **File Explorer**: `nvim-tree.lua`
- **UI**: `lualine.nvim`, `tokyonight.nvim`
- **Syntax**: `nvim-treesitter`

## 💡 Troubleshooting

If you encounter any issues, check the **Health** of your installation:

```bash
:checkhealth
```

## 📜 License

This project is licensed under the **MIT License**. Feel free to fork, modify, and use it as your own!

*Created by [yvng-jie](https://github.com/yvng-jie)*
