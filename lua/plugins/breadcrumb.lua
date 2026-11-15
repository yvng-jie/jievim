return {
  {
    "utilyre/barbecue.nvim",
    dependencies = {
      "SmiteshP/nvim-navic",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require("barbecue").setup({
        show_dirname = false,
      })
    end,
  },
}
