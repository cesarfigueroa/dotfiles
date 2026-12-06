-- Embeds the Claude Code CLI (the same tool you're using right now) inside
-- a Neovim split, with buffer/selection context sent automatically.
-- No separate API key needed since it drives the CLI you already auth'd.
return {
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {},
    keys = {
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude Code" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
    },
  },
}
