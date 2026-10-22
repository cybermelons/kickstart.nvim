-- Init for vscode-neovim only (settings: vscode-neovim.neovimInitVimPaths.darwin).
-- Skips init.lua: no plugins/LSP/UI, no window or scroll tweaks that fight VS Code.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.o.exrc = true -- load project .nvim.lua (trusted once via :trust)

vim.o.clipboard = 'unnamedplus'
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.timeoutlen = 300
vim.o.scrolloff = 0 -- scrolloff>0 fights VS Code viewport sync: <C-d> snaps back up

vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })
vim.keymap.set('n', ';', ':')
vim.keymap.set('n', '<leader>x', require 'run_file', { desc = 'Run current file' })
