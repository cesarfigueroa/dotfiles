-- GitHub Dark Default theme, overriding the Tomorrow-Night colorscheme set
-- in ~/.vimrc (that file stays untouched; this just wins by loading later).
return {
  {
    "projekt0n/github-nvim-theme",
    lazy = false,
    priority = 1000,
    config = function()
      require("github-theme").setup()
      vim.cmd("colorscheme github_dark_default")
    end,
  },
}
