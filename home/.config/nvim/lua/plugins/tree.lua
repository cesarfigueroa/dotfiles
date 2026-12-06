-- File tree sidebar. Requires a Nerd Font in your terminal for the icons
-- (nvim-web-devicons falls back to plain text otherwise, still usable).
return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
    },
    opts = {
      filters = { dotfiles = false },
      git = { enable = true },
      renderer = {
        icons = {
          show = {
            file = false,
            folder = false,
            folder_arrow = true,
            git = false,
          },
          glyphs = {
            folder = {
              arrow_closed = "›",
              arrow_open = "⌄",
            },
          },
        },
      },
    },
  },
}
