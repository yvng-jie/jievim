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
          group = " ",
        },
        win = {
          border = "rounded",
        },
      })

      -- 注册按键描述（分组 + 无插件依赖的独立键）
      wk.add({
        { "<leader>", group = "用户自定义" },
        -- 文件 / 窗口
        { "<leader>w", desc = "保存文件" },
        { "<leader>q", desc = "关闭当前 Buffer" },
        { "<leader>h", desc = "取消搜索高亮" },
        { "<leader>e", group = "文件树" },
        { "<leader>e", desc = "切换文件树" },
        { "<leader>eR", desc = "树根切到当前仓库" },
        { "<leader>fe", desc = "定位当前文件" },
        -- 剪贴板
        { "<leader>y", desc = "复制到系统剪贴板" },
        { "<leader>p", desc = "从系统剪贴板粘贴" },
        -- 查找（telescope）
        { "<leader>f", desc = "格式化代码" },
        { "<leader>ff", desc = "搜索文件" },
        { "<leader>fg", desc = "全局搜索" },
        { "<leader>fb", desc = "Buffer 列表" },
        { "<leader>fh", desc = "查找帮助" },
        -- 调试 / 诊断
        { "<leader>d", group = "调试与诊断" },
        { "<leader>ca", desc = "代码操作" },
        { "<leader>ih", desc = "切换内联类型提示" },
        -- 运行与测试
        { "<leader>r", group = "运行与测试" },
        -- 问题列表
        { "<leader>x", group = "问题列表" },
        -- 搜索替换 / 替换
        { "<leader>s", group = "批量替换" },
        -- 大纲
        { "<leader>o", desc = "大纲侧栏" },
        -- Markdown
        { "<leader>m", group = "Markdown" },
        { "<leader>mm", desc = "切换渲染" },
        { "<leader>mM", desc = "全局切换渲染" },
        { "<leader>mS", desc = "侧边预览" },
        { "<leader>mx", desc = "勾选任务" },
        { "<leader>mf", desc = "对齐表格" },
        { "<leader>mt", group = "表格" },
        { "<leader>mtr", desc = "表格加一行" },
        { "<leader>mtc", desc = "表格加一列" },
        { "<leader>mtd", desc = "表格删一行" },
        -- Git
        { "<leader>gg", desc = "打开 LazyGit" },
        -- 终端
        { "<leader>t", group = "终端" },
        { "<leader>tt", desc = "开关底部终端" },
        { "<leader>t1", desc = "终端 1" },
        { "<leader>t2", desc = "终端 2" },
        { "<leader>t3", desc = "终端 3" },
        { "<leader>tn", desc = "新终端" },
        { "<leader>ts", desc = "选择终端" },
        -- Buffer 切换
        { "<leader>b", group = "Buffer" },
        { "<leader>bn", desc = "下一个 Buffer" },
        { "<leader>bp", desc = "上一个 Buffer" },
        -- 折叠
        { "<leader>z", group = "折叠" },
        { "<leader>zm", desc = "折叠所有" },
        { "<leader>zr", desc = "展开所有" },
        -- 重命名 / 虚拟环境
        { "<leader>rn", desc = "重命名符号" },
        { "<leader>cv", desc = "选择 Python 虚拟环境" },
        -- 内置 LSP 键
        { "gd", desc = "跳转定义" },
        { "gD", desc = "跳转声明" },
        { "gI", desc = "跳转实现" },
        { "gr", desc = "查看引用" },
        { "K", desc = "悬浮文档" },
      })
    end,
  },
}
