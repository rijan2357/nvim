# Neovim Configuration

Personal Neovim configuration using [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager.

## Completion System

Completion is provided by **blink.cmp**, with LSP, buffer, snippet, and path sources.

### Keybindings

#### Completion (blink.cmp)

| Key | Action |
|-----|--------|
| `<C-j>` / `<C-n>` | Navigate down |
| `<C-k>` / `<C-p>` | Navigate up |
| `<CR>` | Confirm selection |
| `<C-Space>` | Manually trigger completion |
| `<C-e>` | Close menu |
| `<C-d>` / `<C-u>` | Scroll docs in preview |

#### Snippets (LuaSnip)

| Key | Action |
|-----|--------|
| `<C-f>` | Jump forward in snippet |
| `<C-b>` | Jump backward in snippet |

## LSP Keybindings

| Key | Action |
|-----|--------|
| `K` | Hover documentation |
| `gd` | Go to definition |
| `gT` | Go to type definition |
| `gi` | Go to implementation |
| `gr` | Find references |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>d` | Open diagnostics float |
| `[d` / `]d` | Previous/next diagnostic |

## Plugins

- **Completion:** blink.cmp, LuaSnip
- **LSP:** nvim-lspconfig (pyright, lua_ls, nim_langserver, tinymist)
- **Syntax:** nvim-treesitter
- **File Explorer:** neo-tree
- **Fuzzy Finder:** telescope.nvim
- **Themes:** catppuccin, onedark, gruvbox-material
- **UI:** heirline (statusline), tabby (tabs), alpha (dashboard), which-key
- **Other:** mini.ai, toggleterm
