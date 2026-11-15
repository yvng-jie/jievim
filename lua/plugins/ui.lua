return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "storm",
      })
      vim.cmd([[colorscheme tokyonight-storm]])

      vim.api.nvim_set_hl(0, "Search", { bg = "#e0af68", fg = "#1a1b26", bold = true })
      vim.api.nvim_set_hl(0, "CurSearch", { bg = "#ff966c", fg = "#1a1b26", bold = true })
    end,
  },
  { "nvim-tree/nvim-web-devicons", lazy = true },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require('lualine').setup({
        options = {
          theme = 'tokyonight',
          component_separators = { left = '', right = ''},
          section_separators = { left = '', right = ''},
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
        },
        sections = {
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename'},
          lualine_x = {
            {
              function()
                local terminals = vim.tbl_filter(function(buf)
                  return vim.bo[buf].buftype == "terminal"
                end, vim.api.nvim_list_bufs())
                if #terminals == 0 then return "" end
                return " " .. #terminals
              end,
              padding = 1,
            },
            'encoding', 'fileformat', 'filetype'
          },
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
      })
    end,
  },
}
