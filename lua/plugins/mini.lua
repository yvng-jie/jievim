-- mini.nvim 单仓库多模块：注释 / 配对 / 包围符 / 文本对象
-- 替代原来的独立 mini.comment 条目（同一能力不重复）
return {
  {
    "nvim-mini/mini.nvim",
    version = false,
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("mini.ai").setup({ n_lines = 500 })
      require("mini.surround").setup()
      require("mini.pairs").setup()
      require("mini.comment").setup()
    end,
  },
}
