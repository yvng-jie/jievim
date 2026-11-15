return {
  -- 1. Mason 本体 (依然负责下载)
  {
    "williamboman/mason.nvim",
    opts = {},
  },

  -- 2. Mason-LSPConfig (负责安装，Neovim 0.11+ 会自动生成 vim.lsp.config)
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls",     -- Lua
        "vtsls",      -- JS/TS/JSX/TSX/React — 与 vue_ls 兼容最佳
        "vue_ls",     -- Vue SFC
        "pyright",    -- Python
        "cssls",      -- CSS/SCSS
        "html",       -- HTML
        "emmet_ls",   -- Emmet 快捷补全
      },
    },
  },

  -- 3. LSP 配置 — 只覆盖需要自定义的部分，其余由 mason-lspconfig 自动生成
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- vtsls: 添加 vue 文件类型，让 vue_ls 能找到运行中的 TS 服务器
      -- 同时禁用 vtsls 的格式化（它不支持 Vue），由 vue_ls 处理
      vim.lsp.config("vtsls", {
        filetypes = { "javascript", "typescript", "javascriptreact", "typescriptreact", "vue" },
        before_init = function(params)
          -- 禁用 vtsls 的格式化（它不支持 Vue 文件格式化），由 vue_ls 处理
          params.capabilities.textDocument.formatting = nil
          params.capabilities.textDocument.rangeFormatting = nil
        end,
      })

      -- vue_ls: 指定 tsdk 路径
      vim.lsp.config("vue_ls", {
        init_options = {
          typescript = {
            tsdk = vim.fn.stdpath("data") .. "/mason/packages/vtsls/node_modules/typescript/lib",
          },
        },
      })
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
