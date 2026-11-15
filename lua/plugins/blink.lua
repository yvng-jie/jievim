-- 补全：blink.cmp 替换 nvim-cmp（nvim-cmp 与 cmp-nvim-lsp 已移除）
-- 必须锁 v1：v2 处于破坏性变更中（kickstart 同样锁 1.*）
-- keymap preset = "enter"：Tab 不被抢走，你的 <Tab> = 折叠 依然可用
return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter" },
    opts = {
      keymap = { preset = "enter" },
      appearance = { use_nvim_cmp_as_default = false },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 300 },
        ghost_text = { enabled = true },
        list = { selection = { preselect = false } },
      },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      signature = { enabled = true },
      cmdline = { enabled = false },
      fuzzy = { implementation = "lua" },
    },
  },
}
