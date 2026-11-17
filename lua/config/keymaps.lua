local keymap = vim.keymap.set

-- 1. 基础编辑与 Leader 键（全局唯一定义处）
vim.g.mapleader = " "
vim.g.maplocalleader = " "

keymap("i", "jk", "<Esc>", { desc = "快速退出插入模式" })
keymap("n", "<leader>w", ":w<cr>", { desc = "保存文件" })
keymap("n", "<leader>q", function()
  local buf_count = 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) and vim.fn.buflisted(buf) then
      buf_count = buf_count + 1
    end
  end
  if buf_count <= 1 then
    vim.cmd("q")
  else
    vim.cmd("bd")
  end
end, { desc = "关闭当前 Buffer" })
keymap("n", "<leader>h", ":nohlsearch<cr>", { desc = "取消搜索高亮" })

-- 2. 窗口导航
keymap("n", "<C-h>", "<C-w>h", { desc = "左移窗口" })
keymap("n", "<C-j>", "<C-w>j", { desc = "下移窗口" })
keymap("n", "<C-k>", "<C-w>k", { desc = "上移窗口" })
keymap("n", "<C-l>", "<C-w>l", { desc = "右移窗口" })
keymap("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "切换文件树" })
keymap("n", "<leader>fe", "<cmd>NvimTreeFindFile<cr>", { desc = "定位当前文件" })

-- 树根切到「当前文件所在 Git 仓库」
-- nvim-tree 一棵树只显示一个仓库的状态，嵌套仓库需手动切根
keymap("n", "<leader>eR", function()
  local api = require("nvim-tree.api")

  -- 取「当前上下文所在目录」：光标在树里时用选中的节点，否则用当前文件
  local function context_dir()
    local buf = vim.api.nvim_get_current_buf()
    if vim.bo[buf].filetype == "NvimTree" then
      local ok, node = pcall(api.node.get_cursor)
      if ok and node and node.absolute_path then
        local p = node.absolute_path
        return vim.fn.isdirectory(p) == 1 and p or vim.fn.fnamemodify(p, ":p:h")
      end
    end
    local file = vim.api.nvim_buf_get_name(buf)
    if file ~= "" then return vim.fn.fnamemodify(file, ":p:h") end
    return vim.fn.getcwd()
  end

  local dir = context_dir()
  local root = vim.fn.systemlist({ "git", "-C", dir, "rev-parse", "--show-toplevel" })[1]
  if vim.v.shell_error ~= 0 or not root or root == "" then
    vim.notify("「" .. vim.fn.fnamemodify(dir, ":~") .. "」不在 Git 仓库中", vim.log.levels.WARN)
    return
  end

  api.tree.open()
  api.tree.change_root(root)
  vim.notify("树根 → " .. vim.fn.fnamemodify(root, ":~"))
end, { desc = "树根切到当前仓库" })

-- 3. Buffer 管理（关闭统一用 <leader>q）
keymap("n", "<leader>bn", ":bnext<cr>", { desc = "下一个 Buffer" })
keymap("n", "<leader>bp", ":bprevious<cr>", { desc = "上一个 Buffer" })
keymap("n", "]b", ":bnext<cr>", { desc = "下一个 Buffer" })
keymap("n", "[b", ":bprevious<cr>", { desc = "上一个 Buffer" })

-- 4. 剪贴板
keymap({ "n", "v" }, "<leader>y", [["+y]], { desc = "复制到系统剪贴板" })
keymap({ "n", "v" }, "<leader>p", [["+p]], { desc = "从系统剪贴板粘贴" })

-- 5. 代码智能辅助（纯内置 LSP，无插件依赖）
keymap("n", "<leader>d", vim.diagnostic.open_float, { desc = "查看诊断" })
keymap("n", "gd", vim.lsp.buf.definition, { desc = "跳转定义" })
keymap("n", "gD", vim.lsp.buf.declaration, { desc = "跳转声明" })
keymap("n", "gI", vim.lsp.buf.implementation, { desc = "跳转实现" })
keymap("n", "K", vim.lsp.buf.hover, { desc = "悬浮文档" })
keymap("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "代码操作" })
keymap("n", "gr", vim.lsp.buf.references, { desc = "查看引用" })

-- 格式化统一走 conform.nvim（见 lua/plugins/formatting.lua）
-- 重命名统一走 inc-rename.nvim（见 lua/plugins/editor.lua）

-- inlay hints 开关（gopls / vtsls 支持）
keymap("n", "<leader>ih", function()
  local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
  vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
  vim.notify("inlay hints: " .. (enabled and "off" or "on"))
end, { desc = "切换内联类型提示" })

-- 折叠：LSP 提供 foldingRange 时按语法折叠（go / py / ts 均支持）
keymap("n", "<Tab>", "za", { desc = "折叠/展开当前代码块", noremap = true, silent = true })
keymap("n", "<Leader>zm", "zM", { desc = "折叠所有代码块", noremap = true, silent = true })
keymap("n", "<Leader>zr", "zR", { desc = "展开所有代码块", noremap = true, silent = true })

-- 6. Git 工具
keymap("n", "<leader>gg", ":LazyGit<cr>", { desc = "打开 LazyGit" })

-- Markdown：勾选 / 取消任务项（- [ ] ↔ - [x]）
keymap("n", "<leader>mx", function()
  if vim.bo.filetype ~= "markdown" then
    vim.notify("只在 markdown 中可用", vim.log.levels.WARN)
    return
  end
  local line = vim.api.nvim_get_current_line()
  local new
  if line:match("^%s*[-*+] %[ %]") then
    new = line:gsub("%[ %]", "[x]", 1)
  elseif line:match("^%s*[-*+] %[[xX]%]") then
    new = line:gsub("%[[xX]%]", "[ ]", 1)
  else
    vim.notify("当前行不是任务项（- [ ]）", vim.log.levels.WARN)
    return
  end
  vim.api.nvim_set_current_line(new)
end, { desc = "Markdown 勾选任务" })

-- 7. 终端
local function toggle_term(id)
  vim.cmd("silent! ToggleTermToggleAll")
  vim.cmd(id .. "ToggleTerm")
end

keymap("n", "<leader>t1", function() toggle_term(1) end, { desc = "终端 1" })
keymap("n", "<leader>t2", function() toggle_term(2) end, { desc = "终端 2" })
keymap("n", "<leader>t3", function() toggle_term(3) end, { desc = "终端 3" })
keymap("n", "<leader>tn", function()
  local terminals = vim.tbl_filter(function(buf)
    return vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buftype == "terminal"
  end, vim.api.nvim_list_bufs())
  toggle_term(#terminals + 1)
end, { desc = "新终端" })
keymap("n", "<leader>ts", ":ToggleTermSelect<cr>", { desc = "选择终端" })
keymap("n", "<leader>tt", function() vim.cmd("ToggleTerm") end, { desc = "开关底部终端" })
keymap("t", "<Esc>", [[<C-\><C-n>]], { desc = "退出终端插入模式" })

-- 8. 命令面板
keymap("n", "<C-S-p>", "<cmd>Telescope commands<cr>", { desc = "命令面板" })
keymap("n", "<leader><space>", "<cmd>Telescope commands<cr>", { desc = "命令面板 (备选)" })
