-- Fuzzy file-finding (Cmd+P equivalent) and project-wide grep (Cmd+Shift+F
-- equivalent). Replaces the CtrlP config left in ~/.vimrc (which has no
-- plugin backing it currently anyway).
return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { -- native sort/matcher, big speedup on large repos; needs `make`/cc
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep project (ripgrep)" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          file_ignore_patterns = { "%.git/" },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
