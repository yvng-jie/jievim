-- 主题：everforest —— 与 Ghostty 终端的 "Everforest Dark Hard" 同源，
-- 并开透明背景，让终端的 background-opacity / background-blur 透出来。

-- 启动时按 macOS 外观决定深浅（不用等 auto-dark-mode 轮询）
local function system_is_dark()
  local out = vim.fn.system({ "defaults", "read", "-g", "AppleInterfaceStyle" })
  return vim.v.shell_error == 0 and out:find("Dark") ~= nil
end

local function apply_theme()
  vim.o.background = system_is_dark() and "dark" or "light"
  vim.g.everforest_background = "hard" -- 对齐 Ghostty 的 Dark Hard
  vim.g.everforest_transparent_background = 1 -- 关键：不铺自己的底色
  vim.g.everforest_enable_italic = 1
  vim.g.everforest_diagnostic_text_highlight = 1
  vim.g.everforest_diagnostic_line_highlight = 1
  vim.g.everforest_current_word = "underline"

  vim.cmd.colorscheme("everforest")

  -- 搜索高亮（用 everforest 自己的调色板：黄 / 橙）
  local dark = vim.o.background == "dark"
  vim.api.nvim_set_hl(0, "Search", {
    bg = dark and "#dbbc7f" or "#f0a000",
    fg = dark and "#2d353b" or "#ffffff",
    bold = true,
  })
  vim.api.nvim_set_hl(0, "CurSearch", {
    bg = dark and "#e69875" or "#e67e80",
    fg = dark and "#2d353b" or "#ffffff",
    bold = true,
  })
end

return {
  -- 唯一主题
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    config = apply_theme,
  },

  -- 跟随 macOS 深/浅色自动切换（终端已配 dark/light 双主题，编辑器要同步）
  {
    "f-person/auto-dark-mode.nvim",
    event = "VeryLazy",
    opts = {
      update_interval = 3000,
      fallback = "dark",
      set_dark_mode = function()
        vim.api.nvim_set_option_value("background", "dark", {})
        apply_theme()
      end,
      set_light_mode = function()
        vim.api.nvim_set_option_value("background", "light", {})
        apply_theme()
      end,
    },
  },

  { "nvim-tree/nvim-web-devicons", lazy = true },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require('lualine').setup({
        options = {
          theme = 'everforest',
          component_separators = { left = '', right = '' },
          section_separators = { left = '', right = '' },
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
                return " " .. #terminals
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
