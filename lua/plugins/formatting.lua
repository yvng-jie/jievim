-- 格式化：conform.nvim 是唯一实现（不装 none-ls / formatter.nvim）
-- lsp_format = "fallback"：有外部格式化器就用，没有回落 LSP（LazyVim 与 kickstart 一致）
return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>f",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "v" },
        desc = "格式化代码",
      },
    },
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofumpt" },
        python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        -- markdown 不给 prettier：它会把整篇文件重排（列表符、空行）。
        -- 表格对齐由 mkdnflow 负责（只动表格，不碰正文）
        lua = { "stylua" },
      },
      default_format_opts = {
        lsp_format = "fallback",
        timeout_ms = 3000,
      },
      format_on_save = function(bufnr)
        if vim.g.autoformat == false then return nil end
        if vim.b[bufnr].bigfile then return nil end
        return { timeout_ms = 1500, lsp_format = "fallback" }
      end,
    },
  },
}
