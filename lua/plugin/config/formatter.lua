return function()
    -- Utilities for creating configurations
    local util = require "formatter.util"
    local filetypes = require "formatter.filetypes"
    -- print(vim.inspect(filetypes))

    -- Provides the Format, FormatWrite, FormatLock, and FormatWriteLock commands
    require("formatter").setup {
        filetype = {
            c = {
                filetypes.c.clangformat,
            },
            cpp = {
                filetypes.cpp.clangformat,
            },
            javascript= {
                filetypes.javascript.prettier,
            },
            typescript= {
                filetypes.javascript.prettier,
            },
            json = {
                filetypes.javascript.prettier,
            },
            javascriptreact = {
                filetypes.javascript.prettier,
            },
            typescriptreact = {
                filetypes.javascript.prettier,
            },
            jsx = {
                filetypes.javascript.prettier,
            },
            tsx = {
                filetypes.javascript.prettier,
            },
            html = {
                filetypes.javascript.prettier,
            },
            css = {
                filetypes.javascript.prettier,
            },
            less = {
                filetypes.javascript.prettier,
            },
            scss = {
                filetypes.javascript.prettier,
            },
            vue = {
                filetypes.javascript.prettier,
            },
            lua = {
                filetypes.stylua
            },
        }
    }

    local opts = { noremap = true, silent = true }
    vim.keymap.set(
        'n',
        '<space>f',
        '<cmd>lua vim.lsp.buf.format({ async = true })<cr>',
        opts
    )
    vim.keymap.set(
        'n',
        '<space>ff',
        ':Format<cr>',
        opts
    )
end
