return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local wk = require("which-key")

      wk.setup({
        delay = function(ctx, plugin)
          return (plugin and plugin.preset) or 300
        end,
        icons = {
          breadcrumb = "»",
          separator = "➜",
          group = " ",
        },
        win = {
          border = "rounded",
        },
      })

      -- 注册按键描述
      wk.add({
        { "<leader>",  group = "用户自定义" },
        { "<leader>w", desc = "保存文件" },
        { "<leader>q", desc = "关闭窗口" },
        { "<leader>h", desc = "取消搜索高亮" },
        { "<leader>e", desc = "切换文件树" },
        { "<leader>fe", desc = "定位当前文件" },
        { "<leader>y", desc = "复制到系统剪贴板" },
        { "<leader>p", desc = "从系统剪贴板粘贴" },
        { "<leader>f", desc = "格式化代码" },
        { "<leader>ff", desc = "搜索文件" },
        { "<leader>fg", desc = "全局搜索" },
        { "<leader>fb", desc = "Buffer 列表" },
        { "<leader>fh", desc = "查找帮助" },
        { "<leader>d", desc = "查看诊断" },
        { "<leader>rn", desc = "重命名符号" },
        { "<leader>ca", desc = "代码操作" },
        { "<leader>gg", desc = "打开 LazyGit" },
        { "<leader>tt", desc = "开关底部终端" },
        { "<leader>t1", desc = "终端 1" },
        { "<leader>t2", desc = "终端 2" },
        { "<leader>t3", desc = "终端 3" },
        { "<leader>tn", desc = "新终端" },
        { "<leader>ts", desc = "选择终端" },
        { "<leader>bn", desc = "下一个 Buffer" },
        { "<leader>bp", desc = "上一个 Buffer" },
        { "<leader>zm", desc = "折叠所有" },
        { "<leader>zr", desc = "展开所有" },
        { "gd", desc = "跳转定义" },
        { "gr", desc = "查看引用" },
        { "K",  desc = "悬浮文档" },
      })
    end,
  },
}
