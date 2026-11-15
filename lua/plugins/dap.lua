-- 调试：nvim-dap（核心）+ dap-ui（面板）+ virtual-text（行内变量值）
-- Go 适配器：dlv（mason delve）  Python：debugpy  JS/TS：js-debug-adapter 直连
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "leoluz/nvim-dap-go",
      "mfussenegger/nvim-dap-python",
      "rcarriga/nvim-dap-ui",
      "theHamsta/nvim-dap-virtual-text",
    },
    keys = {
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "断点开关" },
      { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("断点条件: ")) end, desc = "条件断点" },
      { "<leader>dc", function() require("dap").continue() end, desc = "运行/继续" },
      { "<leader>di", function() require("dap").step_into() end, desc = "步入" },
      { "<leader>do", function() require("dap").step_over() end, desc = "步过" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "步出" },
      { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "运行到光标" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "REPL" },
      { "<leader>dl", function() require("dap").run_last() end, desc = "重跑上次" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "终止" },
      { "<leader>dw", function() require("dap.ui.widgets").hover() end, desc = "查看变量" },
    },
    config = function()
      local dap = require("dap")

      -- Go：dlv 由 mason 提供并已在 PATH
      require("dap-go").setup({})

      -- Python：debugpy-adapter 由 mason 提供
      require("dap-python").setup("debugpy-adapter")

      -- JS/TS：直连 mason 的 js-debug-adapter（nvim-dap-vscode-js 已停更，不引入）
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = { command = "js-debug-adapter", args = { "${port}" } },
      }

      local js_filetypes = { "typescript", "javascript", "typescriptreact", "javascriptreact" }
      for _, ft in ipairs(js_filetypes) do
        dap.configurations[ft] = {
          {
            type = "pwa-node",
            request = "launch",
            name = "启动当前文件",
            program = "${file}",
            cwd = "${workspaceFolder}",
            sourceMaps = true,
            runtimeExecutable = vim.fn.executable("tsx") == 1 and "tsx" or nil,
            skipFiles = { "<node_internals>/**", "node_modules/**" },
          },
          {
            type = "pwa-node",
            request = "attach",
            name = "附加到进程",
            processId = require("dap.utils").pick_process,
            cwd = "${workspaceFolder}",
            sourceMaps = true,
            skipFiles = { "<node_internals>/**", "node_modules/**" },
          },
        }
      end

      -- Python 测试调试快捷键（nvim-dap-python 提供）
      vim.keymap.set("n", "<leader>dPm", function() require("dap-python").test_method() end, { desc = "调试当前测试方法" })
      vim.keymap.set("n", "<leader>dPc", function() require("dap-python").test_class() end, { desc = "调试当前测试类" })
    end,
  },

  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "nvim-neotest/nvim-nio", "mfussenegger/nvim-dap" },
    keys = {
      { "<leader>du", function() require("dapui").toggle({}) end, desc = "调试 UI" },
      { "<leader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "求值" },
    },
    config = function(_, opts)
      local dap, dapui = require("dap"), require("dapui")
      dapui.setup(opts)
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open({}) end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close({}) end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close({}) end
    end,
  },

  {
    "theHamsta/nvim-dap-virtual-text",
    dependencies = { "mfussenegger/nvim-dap" },
    opts = {},
  },
}
