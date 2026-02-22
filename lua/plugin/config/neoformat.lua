return function(use)
    use 'sbdchd/neoformat'
    local opts = { noremap = true, silent = true }
    vim.keymap.set(
        'n',
        '<C-k><C-d>',
        '<cmd>Neoformat<cr>',
        opts
    )
    vim.keymap.set(
        'n',
        '<C-k><C-f>',
        '<cmd>lua vim.lsp.buf.format({ async = true })<cr>',
        opts
    )
end
