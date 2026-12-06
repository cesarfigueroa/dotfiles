-- Neovim 0.12.x's own bundled markdown query has a real core bug: a
-- `#set! conceal_lines` directive on fenced-code-block delimiters calls
-- node:range() on a nil node (neovim/neovim#39032), closed "not planned".
-- It fires as soon as treesitter parses a markdown buffer with a fenced
-- code block — including LSP hover floats, which core renders as
-- filetype=markdown. Core's own ftplugin/markdown.lua unconditionally
-- calls vim.treesitter.start(); this file runs after it (via `after/`)
-- and turns it back off, falling back to legacy regex syntax highlighting
-- for .md buffers and hover popups.
vim.treesitter.stop()
