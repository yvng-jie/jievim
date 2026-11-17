-- LSP 层：mason 统一装工具 + 显式白名单启用 + 全部参数集中在此
return {
  -- 1. mason：唯一的外部工具安装器（格式化/lint/调试适配器）
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog" },
    opts = {
      ui = { border = "rounded" },
      -- 性能优化 ⑨：只装真正要用的工具（Go 工具用 go install 装到 ~/go/bin）
      ensure_installed = {
        "prettier",
        "stylua",
        "debugpy",
        "js-debug-adapter",
      },
    },
  },

  -- 2. LSP 服务：关闭 automatic_enable，改为显式白名单
  -- （mason-lspconfig v2 默认会启用所有装过的 server，导致 pyright/pylsp 抢同一个 buffer）
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = {
      automatic_enable = false,
      ensure_installed = {
        -- gopls 不交给 mason：它只能用 `go install` 装，而 proxy.golang.org 在你这里不通
        -- 已装在 ~/go/bin/gopls，vim.lsp.enable("gopls") 直接从 PATH 取
        "pyright",
        "ruff",
        "vtsls",
        "vue_ls",
        "eslint",
        "tailwindcss",
        "html",
        "cssls",
        "jsonls",
        "lua_ls",
      },
    },
  },

  -- 3. LSP 配置
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local tsdk = vim.fn.stdpath("data") .. "/mason/packages/vtsls/node_modules/typescript/lib"

      -- 全局能力：文件重命名后同步 import
      vim.lsp.config("*", {
        capabilities = {
          workspace = {
            fileOperations = { didRename = true, willRename = true },
          },
        },
      })

      -- 诊断：只用内置实现（不叠第三方美化插件）
      -- 性能优化 ⑦：输入时不刷新诊断
      vim.diagnostic.config({
        update_in_insert = false,
        severity_sort = true,
        underline = true,
        virtual_text = { spacing = 4, source = "if_many", prefix = "●" },
        float = { border = "rounded", source = true },
      })

      -- Go（参数取自 LazyVim lang/go.lua）
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            gofumpt = true,
            usePlaceholders = true,
            completeUnimported = true,
            staticcheck = true,
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-node_modules" },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            analyses = {
              nilness = true,
              unusedparams = true,
              unusedwrite = true,
              useany = true,
            },
          },
        },
      })

      -- Python：pyright 管类型/补全，ruff 管诊断（hover 让给 pyright）
      vim.lsp.config("pyright", {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              typeCheckingMode = "standard",
            },
          },
        },
      })

      vim.lsp.config("ruff", {
        on_init = function(client)
          if client.server_capabilities then
            client.server_capabilities.hoverProvider = false
          end
        end,
      })

      -- TypeScript / JavaScript（参数取自 LazyVim typescript/vtsls.lua）
      vim.lsp.config("vtsls", {
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
        settings = {
          complete_function_calls = true,
          typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            suggest = { completeFunctionCalls = true },
            inlayHints = {
              enumMemberValues = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              parameterNames = { enabled = "literals" },
              parameterTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              variableTypes = { enabled = false },
            },
          },
          vtsls = {
            enableMoveToFileCodeAction = true,
            autoUseWorkspaceTsdk = true,
            experimental = {
              maxInlayHintLength = 30,
              completion = { enableServerSideFuzzyMatch = true },
            },
          },
        },
      })

      -- ESLint：只负责诊断 + 修复，不做格式化（格式化唯一由 conform 负责）
      vim.lsp.config("eslint", {
        settings = {
          workingDirectories = { mode = "auto" },
          format = false,
          validate = "onSave",
        },
      })

      -- Tailwind（Vue/TSX 里写 class 时补全）
      vim.lsp.config("tailwindcss", {
        filetypes = {
          "html", "css", "scss",
          "javascript", "javascriptreact",
          "typescript", "typescriptreact",
          "vue",
        },
      })

      -- Vue：指向 mason 的 vtsls tsdk
      vim.lsp.config("vue_ls", {
        init_options = { typescript = { tsdk = tsdk } },
      })

      -- Lua：格式化交给 stylua，关掉 lua_ls 自带格式化
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            format = { enable = false },
            hint = { enable = true },
            workspace = { checkThirdParty = false },
          },
        },
      })

      -- 最终启用清单（一项能力一个 server，无重叠）
      vim.lsp.enable({
        "gopls",
        "pyright",
        "ruff",
        "vtsls",
        "vue_ls",
        "eslint",
        "tailwindcss",
        "html",
        "cssls",
        "jsonls",
        "lua_ls",
      })

      -- 附加能力：inlay hints + LSP 语法折叠（go / py / ts 服务都提供 foldingRange）
      local fold_group = vim.api.nvim_create_augroup("UserLspFolding", { clear = true })

      local function apply_folding(buf)
        if not vim.api.nvim_buf_is_valid(buf) or vim.b[buf].bigfile then return end
        local supported = false
        for _, c in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
          if c:supports_method("textDocument/foldingRange") then
            supported = true
            break
          end
        end
        if not supported then return end
        for _, win in ipairs(vim.fn.win_findbuf(buf)) do
          vim.wo[win].foldmethod = "expr"
          vim.wo[win].foldexpr = "v:lua.vim.lsp.foldexpr()"
          vim.wo[win].foldlevel = 99
          vim.b[buf].lsp_folding = true
        end
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        group = fold_group,
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if not client then return end

          if
            vim.g.inlay_hints ~= false
            and client:supports_method("textDocument/inlayHint")
            and not vim.tbl_contains({ "vue" }, vim.bo[ev.buf].filetype)
            and not vim.b[ev.buf].bigfile
          then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
          end

          -- LspAttach 可能早于窗口就绪，延后一轮再设置窗口选项
          vim.schedule(function() apply_folding(ev.buf) end)
        end,
      })

      vim.api.nvim_create_autocmd("BufWinEnter", {
        group = fold_group,
        callback = function(ev) apply_folding(ev.buf) end,
      })
    end,
  },
}
