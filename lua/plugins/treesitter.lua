return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local configs = require("nvim-treesitter.config")

      configs.setup({
        -- 确保这些语法解析器已安装
        ensure_installed = {
          "typescript", "tsx", "javascript", "lua", "vim", "python", "html", "css"
        },
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,
        },
      })

      -- 设置折叠 (Treesitter 语法感知折叠)
      -- vim.opt.foldmethod = "expr"
      -- vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      -- vim.opt.foldlevel = 99 -- 默认打开所有折叠
      -- vim.opt.foldlevelstart = 99
      -- vim.opt.foldenable = true
    end,
  },
}
