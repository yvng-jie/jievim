-- 测试：neotest 一套界面通吃 Go / Python / TS
-- 键位用 <leader>r（<leader>t 已被终端占用，避免冲突）
return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "fredrikaverpil/neotest-golang",
      "nvim-neotest/neotest-python",
      "marilari88/neotest-vitest",
    },
    keys = {
      { "<leader>rr", function() require("neotest").run.run() end, desc = "运行最近的测试" },
      { "<leader>rf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "运行当前文件" },
      { "<leader>ra", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "运行全部" },
      { "<leader>rl", function() require("neotest").run.run_last() end, desc = "重跑上次" },
      { "<leader>rd", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "调试最近测试" },
      { "<leader>rs", function() require("neotest").summary.toggle() end, desc = "测试摘要面板" },
      { "<leader>ro", function() require("neotest").output.open({ enter = true, auto_close = true }) end, desc = "查看测试输出" },
      { "<leader>rO", function() require("neotest").output_panel.toggle() end, desc = "输出面板" },
      { "<leader>rS", function() require("neotest").run.stop() end, desc = "停止测试" },
    },
    opts = function()
      -- neotest 要求 adapters 是实例列表（不是 name->opts 的字典）
      local function build(mod, conf)
        local ok, m = pcall(require, mod)
        if not ok or not m then return nil end
        if type(m) == "function" then return m(conf or {}) end
        return m
      end

      local adapters = {}
      local golang = build("neotest-golang", {
        go_test_args = { "-v", "-race", "-count=1" },
        dap_go_enabled = true,
      })
      if golang then adapters[#adapters + 1] = golang end

      local python = build("neotest-python", {
        runner = "pytest",
        dap = { justMyCode = false },
      })
      if python then adapters[#adapters + 1] = python end

      local vitest = build("neotest-vitest")
      if vitest then adapters[#adapters + 1] = vitest end

      return {
        adapters = adapters,
        output = { open_on_run = true },
        quickfix = { open = false },
      }
    end,
  },
}
