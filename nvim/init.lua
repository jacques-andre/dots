-- Basic settings
vim.o.number = true
vim.o.shiftwidth = 2
vim.o.smarttab = true
vim.o.expandtab = true
vim.o.smartindent = true -- Automatically indent new lines
vim.o.cursorline = true -- Highlight the current line
vim.o.termguicolors = true -- Enable 24-bit RGB colors

-- Syntax highlighting and filetype plugins
vim.cmd('syntax enable')
vim.cmd('filetype plugin indent on')

-- Leader key
vim.g.mapleader = ' ' -- Space as the leader key
vim.keymap.set({'n', 'v'}, 'xyy', '"+y', { noremap = true, silent = true, desc = 'Yank to system clipboard' })
