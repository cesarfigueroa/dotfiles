-- AST-based highlighting/indent, replaces regex syntax files for the
-- languages below. Add to ensure_installed as needed.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" }, -- skip the parse/highlight cost when nvim opens with no file
    opts = {
      -- (Markdown treesitter *highlighting* is disabled separately in
      -- after/ftplugin/markdown.lua due to a core Neovim 0.12 bug —
      -- see that file. Parsers stay installed here since indent still
      -- uses them.)
      ensure_installed = {
        "lua", "vim", "vimdoc", "bash",
        "javascript", "typescript", "tsx", "html", "css", "json",
        "python", "ruby", "markdown", "markdown_inline",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}
