# jievim

轻量、丝滑的 Neovim 配置，专注于 **前端开发 (React/Vue) + Python**。

## 特性

- ⚡ **极速启动** — `lazy.nvim` 延迟加载，0 冗余插件
- 🔧 **完整 LSP** — TypeScript/React、Vue、Python、CSS、HTML、Emmet 开箱即用
- 🎯 **轻量文件浏览** — `oil.nvim` 替代传统侧边栏，编辑目录如编辑文本
- 🏷️ **智能标签** — JSX/TSX/Vue 标签自动闭合（`nvim-ts-autotag`）
- 💬 **快速注释** — `gcc` 一键注释/取消注释
- ⌨️ **按键提示** — `which-key.nvim` 按 `<leader>` 后弹出快捷键菜单
- 🔍 **醒目搜索** — 黄色高亮显示搜索结果，Telescope 跳转后自动高亮
- 📂 **Git 集成** — `gitsigns` 行内标记 + `lazygit` 终端 Git GUI

## 要求

- [Neovim](https://neovim.io/) **v0.11.0+**（推荐 v0.12.2）
- [Git](https://git-scm.com/)
- [Nerd Fonts](https://www.nerdfonts.com/)（图标支持）
- [ripgrep](https://github.com/BurntSushi/ripgrep)（Telescope 搜索用）

## 快速开始

```bash
# 备份旧配置
mv ~/.config/nvim ~/.config/nvim.bak

# 克隆配置
git clone https://github.com/yvng-jie/jievim.git ~/.config/nvim

# 启动 Neovim（自动安装插件）
nvim
```

> 首次启动会自动安装插件。如果 GitHub 连接不稳定，已配置自动使用 SSH 协议。

## 📋 快捷键一览

### 文件操作

| 快捷键      | 功能                                  |
| ----------- | ------------------------------------- |
| `<leader>w` | 保存文件                              |
| `<leader>q` | 关闭当前 Buffer（最后 Buffer 时退出） |
| `<leader>e` | 打开 oil 文件目录                     |

### 搜索

| 快捷键       | 功能               |
| ------------ | ------------------ |
| `<leader>ff` | Telescope 搜索文件 |
| `<leader>fg` | Telescope 全局搜索 |
| `<leader>fd` | 当前目录下搜索文件 |
| `<leader>f.` | 当前目录下全文搜索 |
| `<leader>fb` | Buffer 列表        |
| `<leader>fh` | 查找帮助           |

### 代码智能

| 快捷键       | 功能       |
| ------------ | ---------- |
| `gd`         | 跳转定义   |
| `gr`         | 查看引用   |
| `K`          | 悬浮文档   |
| `<leader>rn` | 重命名符号 |
| `<leader>ca` | 代码操作   |
| `<leader>f`  | 格式化代码 |
| `<leader>d`  | 查看诊断   |

### 窗口与 Buffer

| 快捷键             | 功能                      |
| ------------------ | ------------------------- |
| `<C-h/j/k/l>`      | 窗口导航                  |
| `<leader>bn/bp/bd` | 下一个/上一个/关闭 Buffer |
| `jk`               | 退出插入模式              |

### Git

| 快捷键       | 功能         |
| ------------ | ------------ |
| `<leader>gg` | 打开 LazyGit |

### 折叠

| 快捷键       | 功能                |
| ------------ | ------------------- |
| `<Tab>`      | 展开/折叠当前代码块 |
| `<leader>zm` | 折叠所有            |
| `<leader>zr` | 展开所有            |

### 终端

| 快捷键             | 功能         |
| ------------------ | ------------ |
| `<leader>tt`       | 开关浮动终端 |
| `<leader>t1/t2/t3` | 终端 1/2/3   |

## 📦 插件列表

| 类别     | 插件                                                   |
| -------- | ------------------------------------------------------ |
| 包管理   | `lazy.nvim`                                            |
| LSP      | `mason.nvim`, `mason-lspconfig`, `nvim-lspconfig`      |
| 补全     | `nvim-cmp` + `cmp-nvim-lsp`                            |
| 语法     | `nvim-treesitter`                                      |
| 搜索     | `telescope.nvim` + `telescope-fzf-native`              |
| 文件浏览 | `oil.nvim`（替代 NvimTree）                            |
| UI       | `tokyonight.nvim`, `lualine.nvim`, `nvim-web-devicons` |
| 按键提示 | `which-key.nvim`                                       |
| Git      | `gitsigns.nvim`, `lazygit.nvim`                        |
| 终端     | `toggleterm.nvim`                                      |
| 标签     | `nvim-ts-autotag`                                      |
| 注释     | `Comment.nvim`                                         |

## 🔧 故障排除

```bash
:checkhealth          # 检查环境
:Lazy check           # 检查插件更新
:TSInstallInfo        # 查看 Treesitter 解析器状态
:Mason                # 管理 LSP 服务器
```

## 📜 许可证

MIT License. Fork 自由，修改自由。

_Created by [yvng-jie](https://github.com/yvng-jie)_
