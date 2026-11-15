require("config.options")
require("config.keymaps")
require("config.lazy")

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.schedule(function()
      vim.cmd("NvimTreeOpen")
    end)
  end,
})
