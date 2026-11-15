-- nvim-treesitter 重做为 main 分支的正确用法
-- main 分支的 config.setup() 只接受 { install_dir }，
-- 高亮需要在 FileType 时显式 vim.treesitter.start()（旧分支的 highlight.enable 已失效）
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({})

      -- 性能优化 ⑤：只装实际用到的 parser
      local wanted = {
        "go", "gomod", "gosum", "gotmpl",
        "python",
        "typescript", "tsx", "javascript",
        "vue",
        "json", "lua",
        "markdown", "markdown_inline",
        "bash", "yaml", "dockerfile",
        "html", "css",
      }

      local installed = require("nvim-treesitter.config").get_installed("parsers") or {}
      local missing = vim.tbl_filter(function(lang)
        return not vim.tbl_contains(installed, lang)
      end, wanted)

      if #missing > 0 then
        require("nvim-treesitter").install(missing)
      end

      -- 打开文件时按需启动高亮（大文件跳过）
      local group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(ev)
          if vim.b[ev.buf].bigfile then return end
          local ok = pcall(vim.treesitter.start, ev.buf)
          if not ok then return end
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      -- 折叠回退：server 不提供 foldingRange（如 pyright）时用 treesitter 折叠
      -- LSP 能提供时，lsp.lua 会覆盖成 vim.lsp.foldexpr()
      vim.api.nvim_create_autocmd("BufWinEnter", {
        group = group,
        callback = function(ev)
          local buf = ev.buf
          if vim.b[buf].bigfile or vim.b[buf].lsp_folding then return end
          local ok = pcall(vim.treesitter.get_parser, buf)
          if not ok then return end
          for _, win in ipairs(vim.fn.win_findbuf(buf)) do
            vim.wo[win].foldmethod = "expr"
            vim.wo[win].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[win].foldlevel = 99
          end
        end,
      })
    end,
  },
}
