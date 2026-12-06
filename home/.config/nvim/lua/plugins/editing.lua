-- Small editing quality-of-life additions. Comment.nvim is intentionally
-- omitted: Neovim 0.10+ ships built-in `gc`/`gcc` commenting, which is
-- enough — no plugin needed.
--
-- No statusline plugin: the plain `set statusline=\ %F\ %m` in ~/.vimrc
-- covers it, so lualine.nvim was dropped rather than lazy-loaded.
return {
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy", -- only needed once you press ys/cs/ds, not at startup
    opts = {},
  },
}
