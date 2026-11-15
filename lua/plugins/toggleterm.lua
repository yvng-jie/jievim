return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "ToggleTermSelect", "ToggleTermToggleAll" },
  config = function()
    require("toggleterm").setup({
      size = 15,
      open_mapping = [[<c-\>]],
      hide_numbers = false,
      shade_terminals = true,
      direction = "horizontal",
      close_on_exit = true,
    })
  end,
}
