return {
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      -- 标签切换（注意：会覆盖 Vim 原生的 H=屏幕顶 / L=屏幕底）
      { "H", "<cmd>BufferLineCyclePrev<cr>", desc = "上一个标签" },
      { "L", "<cmd>BufferLineCycleNext<cr>", desc = "下一个标签" },
      -- 不改原生 H/L 的替代键（终端需支持 Alt 键直传）
      { "<A-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "上一个标签 (Alt)" },
      { "<A-l>", "<cmd>BufferLineCycleNext<cr>", desc = "下一个标签 (Alt)" },
    },
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          numbers = "none",
          close_command = "bdelete! %d",
          right_mouse_command = "bdelete! %d",
          indicator = {
            icon = "▎",
            style = "icon",
          },
          buffer_close_icon = "",
          modified_icon = "●",
          left_trunc_marker = "",
          right_trunc_marker = "",
          max_name_length = 18,
          max_prefix_length = 15,
          tab_size = 18,
          diagnostics = "nvim_lsp",
          diagnostics_indicator = function(count, level, diagnostics_dict, context)
            return "(" .. count .. ")"
          end,
          separator_style = "thin",
          always_show_bufferline = true,
          sort_by = "id",
        },
      })
    end,
  },
}
