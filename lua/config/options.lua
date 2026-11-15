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
opt.hlsearch = true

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

-- 折叠配置（由 treesitter.lua 管理）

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

--------------------------------------------------
-- mason bin 加入 PATH-- （conform 的 goimports/prettier/stylua、dap 适配器、pyright-langserver 等都靠它）
--------------------------------------------------

vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

-- nvim-navic：多个 LSP 同时挂载同一 buffer（如 vue_ls + vtsls）时不告警
vim.g.navic_silence = true

--------------------------------------------------
-- 保存时自动格式化开关（性能/习惯兜底）
-- 临时关闭：:lua vim.g.autoformat = false
--------------------------------------------------

vim.g.autoformat = true

--------------------------------------------------
-- 大文件防护（性能优化 ⑥）
-- >1MB 或 >5000 行：关 treesitter / 折叠 / undofile，避免卡顿
--------------------------------------------------

local bigfile = vim.api.nvim_create_augroup("UserBigFile", { clear = true })

vim.api.nvim_create_autocmd("BufReadPost", {
  group = bigfile,
  callback = function(ev)
    if vim.b[ev.buf].bigfile_checked then return end
    vim.b[ev.buf].bigfile_checked = true

    local path = vim.api.nvim_buf_get_name(ev.buf)
    if path == "" then return end

    local ok, stat = pcall(vim.uv.fs_stat, path)
    local size = (ok and stat and stat.size) or 0
    local lines = vim.api.nvim_buf_line_count(ev.buf)

    if size > 1024 * 1024 or lines > 5000 then
      vim.b[ev.buf].bigfile = true
      vim.bo[ev.buf].undofile = false
      vim.bo[ev.buf].foldmethod = "manual"
      vim.bo[ev.buf].spell = false
      pcall(vim.treesitter.stop, ev.buf)
      vim.notify(
        ("大文件模式：%s（%d 行），已关闭 treesitter/折叠/undo"):format(
          vim.fn.fnamemodify(path, ":t"),
          lines
        ),
        vim.log.levels.WARN
      )
    end
  end,
})

