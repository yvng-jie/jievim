return {
  {
    "stevearc/oil.nvim",
    lazy = true,
    keys = {
      { "<leader>e", "<cmd>Oil<cr>", desc = "打开文件目录" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("oil").setup({
        -- oil 将在此目录下打开，默认当前 buffer 所在目录
        default_file_explorer = true,
        -- 删除文件时送到回收站，而不是永久删除
        trash = true,
        -- 使用系统快捷键
        keymaps = {
          ["g?"] = "actions.show_help",
          ["<CR>"] = "actions.select",
          ["<C-v>"] = "actions.select_vsplit",
          ["<C-s>"] = "actions.select_split",
          ["<C-t>"] = "actions.select_tab",
          ["<C-p>"] = "actions.preview",
          ["<C-c>"] = "actions.close",
          ["<C-l>"] = "actions.refresh",
          ["-"] = "actions.parent",
          ["_"] = "actions.open_cwd",
          ["`"] = "actions.cd",
          ["~"] = "actions.tcd",
          ["g."] = "actions.toggle_hidden",
        },
        view_options = {
          -- 显示隐藏文件
          show_hidden = false,
          -- 对目录先按名称排序，再排文件
          sort = {
            { "type", "asc" },
            { "name", "asc" },
          },
        },
        -- 在文件列表中显示的列
        columns = {
          "icon",       -- 文件图标
          -- "permissions", -- 权限（可选）
          -- "size",        -- 大小（可选）
          -- "mtime",       -- 修改时间（可选）
        },
        -- 浮动窗口配置
        float = {
          padding = 2,
          max_width = 80,
          max_height = 0,
          border = "rounded",
          win_options = {
            winblend = 0,
          },
        },
      })

      -- 打开目录时自动使用 oil 代替 netrw
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "oil",
        callback = function()
          -- 在 oil buffer 中禁用相对行号，保持界面清爽
          vim.opt_local.relativenumber = false
        end,
      })
    end,
  },
}
