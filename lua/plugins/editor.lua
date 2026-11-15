-- 编辑器手感层：每项能力只有一个实现
return {
  -- 跳转：flash.nvim
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "快速跳转" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "按语法节点跳转" },
    },
  },

  -- 重命名：inc-rename（带实时预览，替代裸 LSP rename）
  {
    "smjonas/inc-rename.nvim",
    cmd = "IncRename",
    keys = {
      {
        "<leader>rn",
        function() return ":IncRename " .. vim.fn.expand("<cword>") end,
        expr = true,
        desc = "重命名符号",
      },
    },
    opts = {},
  },

  -- 问题列表 / 符号列表：trouble.nvim（与内置内联诊断不重复）
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "全部诊断列表" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "当前文件诊断" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "符号大纲列表" },
      { "<leader>xl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP 定义/引用" },
    },
    opts = {},
  },

  -- LSP 进度：fidget.nvim
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {
      notification = { window = { winblend = 0 } },
      progress = { suppress_on_insert = true },
    },
  },

  -- 会话：auto-session（按目录恢复窗口/Buffer 布局）
  {
    "rmagatti/auto-session",
    event = "VimEnter",
    opts = {
      auto_restore = true,
      suppressed_dirs = { "~/", "~/Downloads", "/" },
    },
  },

  -- 批量搜索替换：grug-far（替代 VSCode 的全局替换）
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    keys = {
      { "<leader>sr", function() require("grug-far").open() end, desc = "批量搜索替换" },
      { "<leader>sR", function() require("grug-far").open({ prefills = { paths = vim.fn.expand("%") } }) end, desc = "当前文件内替换" },
    },
    opts = {},
  },

  -- 大纲：aerial（全文函数/符号结构，与 barbecue 的“当前位置”不重复）
  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen" },
    keys = {
      { "<leader>o", "<cmd>AerialToggle<cr>", desc = "大纲侧栏" },
    },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      backends = { "lsp", "treesitter" },
      layout = { min_width = 28 },
      show_guides = true,
    },
  },

  -- Python 虚拟环境选择：venv-selector（唯一实现）
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
    cmd = "VenvSelect",
    ft = "python",
    keys = {
      { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "选择虚拟环境", ft = "python" },
    },
    opts = {
      options = {
        notify_user_on_venv_activation = true,
        override_notify = false,
      },
    },
  },
}
