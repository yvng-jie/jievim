-- Markdown 渲染：render-markdown 是唯一实现（在 buffer 内渲染，不依赖浏览器）
-- 依赖已装好的 treesitter markdown / markdown_inline parser
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    cmd = { "RenderMarkdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>mm", "<cmd>RenderMarkdown buf_toggle<cr>", ft = "markdown", desc = "切换 Markdown 渲染" },
      { "<leader>mM", "<cmd>RenderMarkdown toggle<cr>", desc = "全局切换 Markdown 渲染" },
      { "<leader>mS", "<cmd>RenderMarkdown preview<cr>", ft = "markdown", desc = "侧边预览渲染结果" },
    },
    opts = {
      preset = "lazy",
      -- 光标所在行保留原始文本（反隐藏），编辑时不会看不到 ** 和 #
      anti_conceal = { enabled = true },
      heading = {
        sign = false,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        width = "full",
      },
      code = {
        sign = false,
        width = "block",
        border = "thin",
        left_pad = 1,
        right_pad = 1,
        language_pad = 1,
        min_width = 40,
      },
      checkbox = {
        unchecked = "󰄱 ",
        checked = "󰱒 ",
      },
      bullet = {
        icons = { "●", "○", "◆", "◇" },
      },
      quote = { icon = "▋" },
      pipe_table = { preset = "round" },
      link = { enabled = true },
      indent = { enabled = true },
    },
  },

  -- 表格自动对齐：mkdnflow 只启用 tables 模块，其他能力全部关闭（避免抢键位/重复功能）
  {
    "jakewvincent/mkdnflow.nvim",
    ft = { "markdown" },
    opts = {
      modules = {
        bib = false,
        buffers = false,
        conceal = false,
        cursor = true,
        folds = false,
        foldtext = false,
        links = false,
        lists = false,
        maps = true, -- 打开，但下面把非表格类默认映射全部关掉
        paths = false,
        tables = true,
        templates = false,
        to_do = false,
        yaml = false,
        completion = false,
        notebook = false,
        backlinks = false,
      },
      mappings = {
        -- 关掉所有会抢键位的默认映射（<Tab> 折叠、o/O、<CR>、<BS>、]] 等都保留 Vim 原生）
        MkdnEnter = false,
        MkdnGoBack = false,
        MkdnGoForward = false,
        MkdnMoveSource = false,
        MkdnNextLink = false,
        MkdnPrevLink = false,
        MkdnFollowLink = false,
        MkdnDestroyLink = false,
        MkdnTagSpan = false,
        MkdnYankAnchorLink = false,
        MkdnYankFileAnchorLink = false,
        MkdnNextHeading = false,
        MkdnPrevHeading = false,
        MkdnNextHeadingSame = false,
        MkdnPrevHeadingSame = false,
        MkdnIncreaseHeading = false,
        MkdnDecreaseHeading = false,
        MkdnIncreaseHeadingOp = false,
        MkdnDecreaseHeadingOp = false,
        MkdnToggleToDo = false,
        MkdnNewListItem = false,
        MkdnNewListItemBelowInsert = false,
        MkdnNewListItemAboveInsert = false,
        MkdnExtendList = false,
        MkdnUpdateNumbering = false,
        -- 只保留表格相关：insert 模式下 <Tab>/<S-Tab> 在表格内跳格并自动对齐
        MkdnTableNextCell = { "i", "<Tab>" },
        MkdnTablePrevCell = { "i", "<S-Tab>" },
        MkdnTableNextRow = false,
        MkdnTablePrevRow = false,
        MkdnTableNewRowBelow = { "n", "<leader>mtr" },
        MkdnTableNewRowAbove = false,
        MkdnTableNewColAfter = { "n", "<leader>mtc" },
        MkdnTableNewColBefore = false,
        MkdnTableDeleteRow = { "n", "<leader>mtd" },
        MkdnTableDeleteCol = false,
        MkdnTableAlignLeft = false,
        MkdnTableAlignRight = false,
        MkdnTableAlignCenter = false,
        MkdnTableAlignDefault = false,
      },
      tables = {
        type = "pipe",
        trim_whitespace = true,
        format_on_move = true, -- 光标进入/移动表格时自动对齐
        auto_extend_rows = false,
        auto_extend_cols = false,
        style = {
          cell_padding = 1,
          separator_padding = 1,
          outer_pipes = true,
          apply_alignment = true, -- 保留 :--- / ---: / :---: 对齐标记
        },
      },
    },
    keys = {
      { "<leader>mf", "<cmd>MkdnTableFormat<cr>", ft = "markdown", desc = "对齐当前表格" },
    },
  },
}
