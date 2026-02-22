-- vim.g.mapleader=" "
vim.o.clipboard = "unnamed"
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.timeoutlen = 1000
vim.o.autoindent = true
vim.o.smartindent = false
vim.o.termguicolors = true
vim.env.LANG = 'en_US.UTF-8'

local opts = { noremap = true }
vim.api.nvim_set_keymap("i", "jk", "<esc>", opts)
vim.api.nvim_set_keymap('t', 'jk', [[<C-\><C-n>]], opts)
vim.api.nvim_set_keymap('t', '<esc>', [[<C-\><C-n>]], opts)
vim.api.nvim_set_keymap('n', '<a-h>', ':wincmd h<CR>', opts)
vim.api.nvim_set_keymap('n', '<a-j>', ':wincmd j<CR>', opts)
vim.api.nvim_set_keymap('n', '<a-k>', ':wincmd k<CR>', opts)
vim.api.nvim_set_keymap('n', '<a-l>', ':wincmd l<CR>', opts)
vim.api.nvim_set_keymap('n', '<leader>cb', ':%bd|e#|bd#<CR>', opts)

function open_explorer()
    -- local cmd = string.format("!start %s", vim.fn.expand("%:p:h"));
    local cmd = "!start ."
    vim.cmd(cmd)
end

vim.api.nvim_set_keymap("n", "<leader>e", ':lua open_explorer()<cr><cr>', { noremap = true, silent = true })

-- use neoformat instread of this
-- vim.cmd [[nnoremap <c-k><c-p> :silent %!prettier --stdin-filepath %<CR>]]

-- How to set shell path containing space?
-- let &shell='"C:/Program Files/Git/bin/bash.exe"'
-- https://github.com/vim/vim/issues/5136
vim.cmd [[
set encoding=utf-8
set fileencoding=utf-8
set termencoding=utf-8

set shell=bash
set shellcmdflag=-c
set shellquote=
set shellxquote=
set shellslash
]]

vim.cmd [[packadd packer.nvim]]

-- code formatter
require('impatient')
require("plugin.config.formatter")()
require("plugin.plugin")()
