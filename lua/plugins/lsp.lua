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
      ensure_installed = {
        "lua_ls",     -- Lua
        "ts_ls",      -- JS/TS/JSX/TSX (React)
        "vue_ls",     -- Vue SFC
        "pyright",    -- Python
        "cssls",      -- CSS/SCSS
        "html",       -- HTML
        "emmet_ls",   -- Emmet 快捷补全
      },
    },
  },

  -- 3. LSP 配置 (使用 0.11+ 的新语法)
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Lua
      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server" },
        root_markers = { ".luarc.json", ".git" },
      })
      vim.lsp.enable("lua_ls")

      -- TypeScript / JavaScript / React (TSX/JSX)
      vim.lsp.config("typescript-language-server", {
        cmd = { "typescript-language-server", "--stdio" },
        root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
        filetypes = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
      })
      vim.lsp.enable("typescript-language-server")

      -- Vue
      vim.lsp.config("vue-language-server", {
        cmd = { "vue-language-server", "--stdio" },
        root_markers = { "vue.config.js", "nuxt.config.js", "nuxt.config.ts", "package.json", ".git" },
        filetypes = { "vue" },
        init_options = {
          typescript = {
            tsdk = vim.fn.stdpath("data") .. "/mason/packages/typescript-language-server/node_modules/typescript/lib",
          },
        },
      })
      vim.lsp.enable("vue-language-server")

      -- Python
      vim.lsp.config("pyright", {
        cmd = { "pyright-langserver", "--stdio" },
        root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
        filetypes = { "python" },
      })
      vim.lsp.enable("pyright")

      -- CSS
      vim.lsp.config("css-lsp", {
        cmd = { "css-languageserver", "--stdio" },
        root_markers = { "package.json", ".git" },
        filetypes = { "css", "scss", "less" },
      })
      vim.lsp.enable("css-lsp")

      -- HTML
      vim.lsp.config("html-lsp", {
        cmd = { "html-languageserver", "--stdio" },
        root_markers = { "package.json", ".git" },
        filetypes = { "html" },
      })
      vim.lsp.enable("html-lsp")

      -- Emmet
      vim.lsp.config("emmet-ls", {
        cmd = { "emmet-ls", "--stdio" },
        filetypes = { "html", "css", "scss", "javascriptreact", "typescriptreact", "vue" },
      })
      vim.lsp.enable("emmet-ls")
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
