-- Keymappings ---
vim.g.mapleader = " "
-- Map double space to escape in insert mode
vim.keymap.set("i", "<space><space>", "<esc>", { noremap = true, silent = true, desc = "Escape insert mode" })

vim.keymap.set('n', '<leader>w', ':w<CR>', { silent = true, desc = "Save file" })
vim.keymap.set('n', '<leader>q', ':q<CR>', { silent = true, desc = "Quit" })

require("plugins")

-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- UI
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.cursorline = true
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Persistence
vim.opt.undofile = true

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Set a shorter timeout for key sequences, crucial for the double-space mapping
vim.opt.timeoutlen = 300

-- colorscheme --
vim.cmd.colorscheme "gruvbox-material"

-- registers --
vim.fn.setreg('p', 'V}k:j\n')
