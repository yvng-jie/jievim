return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local configs = require("nvim-treesitter.config")

      configs.setup({
        -- 确保这些语法解析器已安装
        ensure_installed = {
          "typescript", "tsx", "javascript", "lua", "vim", "python",
          "html", "css", "scss", "vue", "json",
          "markdown", "markdown_inline",
        },
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,
        },
      })

      -- 暂用 indent 折叠（更稳定），确认 Treesitter 折叠方案后再启用
      vim.opt.foldmethod = "indent"
      vim.opt.foldlevel = 99
      vim.opt.foldlevelstart = 99
      vim.opt.foldenable = true
    end,
  },
}
