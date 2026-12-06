-- ~/.config/nvim/init.lua
--
-- Neovim-only additions on top of the existing plain-Vim config.
-- ~/.vimrc is left completely untouched and is sourced as-is below, so every
-- option/mapping/colorscheme/abbreviation you already have keeps working
-- verbatim in both `vim` and `nvim`. Everything past that point is new:
-- lazy.nvim + a modern search/tree/LSP/completion/AI stack, Neovim-only.

-- 1. Make classic-Vim assets (pathogen, colors/tomorrow-night.vim) resolvable,
--    then source the untouched vimrc.
vim.opt.runtimepath:prepend(vim.fn.expand("~/.vim"))
vim.cmd("source ~/.vimrc")

-- vimrc sets `let mapleader = ","` — vim.g.mapleader is already populated by
-- the source above, so lazy.nvim's keymaps below inherit it automatically.

-- 2. Bootstrap lazy.nvim (https://github.com/folke/lazy.nvim)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.runtimepath:prepend(lazypath)

-- 3. Neovim-only quality-of-life options that classic Vim doesn't have.
vim.opt.termguicolors = true -- lets Treesitter/plugins use full 24-bit color
vim.opt.signcolumn = "yes" -- stable gutter for gitsigns/LSP diagnostics
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.updatetime = 250 -- faster CursorHold, used by LSP hover/diagnostics

-- 4. Load plugin specs from lua/plugins/*.lua
require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "habamax" } }, -- fallback only; vimrc sets the real one
  checker = { enabled = false },
})
