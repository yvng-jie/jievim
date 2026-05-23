local opt = vim.opt

--------------------------------------------------
-- 基础缩进 (通用)
--------------------------------------------------

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true

--------------------------------------------------
-- UI 与 视觉优化
-------------------------------------------------

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes:1" -- 限制宽度，防止闪烁
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.fillchars = { eob = " ", fold = " ", foldopen = "", foldclose = "" } -- 美化折叠符号

--------------------------------------------------
-- 搜索
--------------------------------------------------

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = false

--------------------------------------------------
-- 系统与持久化
--------------------------------------------------

opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.swapfile = false
opt.undofile = true
opt.updatetime = 200 -- 结合 LSP 诊断延迟
opt.timeoutlen = 300 -- 减小映射触发延迟

--------------------------------------------------
-- 分屏与折叠 (核心优化)
--------------------------------------------------

opt.splitbelow = true
opt.splitright = true

-- 折叠配置优化：增加防御性，避免 Treesitter 未加载时报错

opt.foldmethod = "indent"
-- opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

--------------------------------------------------
-- 补全与显示
--------------------------------------------------

opt.completeopt = { "menu", "menuone", "noselect" }
opt.wildmode = "longest:full,full" -- 命令行补全优化
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }

--------------------------------------------------
-- 自动命令 (保持简洁)
--------------------------------------------------

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Python 缩进

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "python",
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- Markdown/Text 优化

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- 高亮 yank 内容 (增强体验)

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function() vim.highlight.on_yank({ higroup = "Visual", timeout = 200 }) end,
})

