# Neovim Quickstart — What's New

Your leader key is **`,`** (comma) — set in `~/.vimrc` line 9, unchanged. Every
mapping below is written as `<leader>x`, which means "press `,` then `x`".

`~/.vimrc` itself is untouched — all your old hjkl/split/whitespace muscle
memory still works exactly as before, in both `vim` and `nvim`. Everything
below is additive, and only exists in `nvim`.

Config lives in `~/.config/nvim/init.lua` + `~/.config/nvim/lua/plugins/*.lua`,
one file per concern. Plugin manager is [lazy.nvim](https://github.com/folke/lazy.nvim)
— run `:Lazy` any time to see status, updates, or logs.

---

## Fuzzy find & grep (`lua/plugins/search.lua`)

The Cmd+P / Cmd+Shift+F you were missing. Backed by Telescope + ripgrep.

| Keys | Does |
|---|---|
| `,ff` | Find files by name (fuzzy) |
| `,fg` | **Grep entire project** (Cmd+Shift+F equivalent) — type to search live |
| `,fb` | Switch between open buffers |
| `,fh` | Search Vim help docs |
| `,fr` | Recently opened files |

Inside any Telescope window: type to filter, `<C-j>`/`<C-k>` or arrows to
move, `<Enter>` to open, `<C-x>`/`<C-v>`/`<C-t>` to open in a split/vsplit/tab,
`<Esc>` to cancel.

## File tree (`lua/plugins/tree.lua`)

| Keys | Does |
|---|---|
| `,e` | Toggle the file tree sidebar |

Inside the tree: `<Enter>` or `o` opens, `a` creates a file/dir, `d` deletes,
`r` renames, `-` goes up a directory, `q` closes the tree.

Honestly — once `,ff` and `,fg` are fast, you may reach for the tree less
than you'd expect. Worth noticing whether you actually use it after a week.

## Syntax highlighting (`lua/plugins/treesitter.lua`)

No keys to learn — this silently replaces the old regex-based `syntax
enable` highlighting with real parser-based highlighting for the languages
listed in that file (Lua, JS/TS, Python, Ruby, etc.). If you open a filetype
that looks unhighlighted, add it to `ensure_installed` and run `:TSUpdate`.

## LSP — go-to-definition, references, diagnostics (`lua/plugins/lsp.lua`)

This is the actual IDE stuff. Only works for a language once its server is
installed — right now only `lua_ls` (for editing this config) is installed
via `:Mason`. **Tell me what languages you want (Java/Kotlin for this repo,
TS for the webapp, etc.) and I'll wire up the servers** — until then these
keys are inert outside Lua files.

| Keys | Does |
|---|---|
| `gd` | Go to definition |
| `gr` | List references |
| `K` | Hover docs for symbol under cursor |
| `,rn` | Rename symbol (project-wide) |
| `,ca` | Code actions (quick fixes, imports, etc.) |
| `[d` / `]d` | Jump to previous/next diagnostic (error/warning) |

`:Mason` opens a UI to install/remove language servers by hand.

## Autocomplete (`lua/plugins/completion.lua`)

Automatic — as you type in insert mode, a completion menu pops up (powered
by blink.cmp, sourced from LSP + snippets + buffer words).

| Keys | Does |
|---|---|
| `<C-n>` / `<C-p>` (insert mode) | Next / previous completion item |
| `<C-y>` (insert mode) | Accept the selected item |
| `<C-e>` | Dismiss the menu |

## Git (`lua/plugins/git.lua`)

**Fugitive** — full Git commands from inside Vim, no keymaps of its own, just
`:` commands:

| Command | Does |
|---|---|
| `:G` or `:Git` | Open git status in a window |
| `:Gdiffsplit` | Diff current file against index |
| `:Gblame` | Blame the current file |
| `:Gcommit` | Commit |

**Gitsigns** — inline `+`/`~`/`-` markers in the left gutter for uncommitted
changes:

| Keys | Does |
|---|---|
| `]c` / `[c` | Jump to next/previous changed hunk |
| `,hp` | Preview the hunk's diff in a popup |
| `,hs` | Stage the hunk under cursor |
| `,hr` | Reset (discard) the hunk under cursor |

## Editing extras (`lua/plugins/editing.lua`)

**nvim-surround** — add/change/delete surrounding quotes, brackets, tags:

| Keys | Does |
|---|---|
| `ys{motion}{char}` | Add surround, e.g. `ysiw"` wraps the word in `"` |
| `cs{old}{new}` | Change surround, e.g. `cs"'` turns `"foo"` into `'foo'` |
| `ds{char}` | Delete surround, e.g. `ds"` strips the quotes |

**Comments** — built into Neovim itself now, no plugin needed:

| Keys | Does |
|---|---|
| `gcc` | Toggle comment on current line |
| `gc{motion}` | Toggle comment over a motion, e.g. `gcj` comments this + next line |
| `gc` (visual mode) | Toggle comment on selection |

**lualine** — just a nicer statusline, no keys, purely visual.

## AI: Claude Code inside Neovim (`lua/plugins/ai.lua`)

This embeds the exact CLI you're using right now in a split, with buffer
context sent automatically.

| Keys | Does |
|---|---|
| `,ac` | Toggle a Claude Code terminal split |
| `,as` (visual mode) | Send the selected text to Claude as context |

---

## First-day checklist

1. Open `nvim` anywhere — plugins are already installed (`:Lazy` to confirm all green).
2. Try `,ff` in this repo, then `,fg` and search for a symbol you know exists.
3. Try `,e` to see the tree once, then try going a day without it using only `,ff`/`,fb`.
4. Open a Lua file (e.g. `~/.config/nvim/init.lua`) and try `gd`/`K` on a function call to see LSP working.
5. Tell me which languages (Java, Kotlin, TS) you want real LSP support for — that's the next step.
