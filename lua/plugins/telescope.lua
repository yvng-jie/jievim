return {
  "nvim-telescope/telescope.nvim",
  branch = "master", -- 使用主分支以适配最新 Neovim
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope 查找文件" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope 全局搜索" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope 查找 Buffer" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope 查找帮助" },
  },
  config = function()
    local telescope = require("telescope")

    -- 完全移除任何 buffer_previewer_maker 自定义逻辑
    -- 让插件完全回归默认，这样它就会使用它自己内置的、适配 0.11 的逻辑
    telescope.setup({
      defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
      },
    })

    telescope.load_extension("fzf")
  end,
}
