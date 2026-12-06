-- Autocompletion. blink.cmp is the current standard-issue choice (fast,
-- minimal config, no snippet-engine dependency required to get started).
return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter", -- no need to load before you start typing
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = { preset = "default" }, -- <C-y> accept, <C-n>/<C-p> navigate
      appearance = { nerd_font_variant = "mono" },
      completion = { documentation = { auto_show = true } },
      signature = { enabled = true }, -- argument hints in a floating window as you type a call
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },
}
