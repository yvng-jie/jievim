return {
  -- 1. Mason 本体 (依然负责下载)
  {
    "williamboman/mason.nvim",
    opts = {},
  },

  -- 2. Mason-LSPConfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = { "lua_ls" }, -- 在这里填入你需要安装的语言服务器
    },
  },

  -- 3. LSP 配置 (使用 0.11+ 的新语法)
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- 新版语法：不需要再用 setup()，直接在 vim.lsp.config 中定义
      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server" },
        root_markers = { ".luarc.json", ".git" },
      })
      
      -- 如果你需要启用它
      vim.lsp.enable("lua_ls")
    end,
  },

  -- 4. 补全引擎
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        sources = { { name = "nvim_lsp" } },
        mapping = cmp.mapping.preset.insert({
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
        }),
      })
    end,
  },
}
