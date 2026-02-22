function NvimTreeFocusCurrentBuffer()
    local buf_name = vim.api.nvim_buf_get_name(0)
    local nt_api = require("nvim-tree.api")
    nt_api.tree.focus()
    nt_api.tree.find_file(buf_name)
end

return function()
    require("nvim-tree").setup({
        sync_root_with_cwd = false,
        respect_buf_cwd = true,
        update_focused_file = {
            enable = true,
            update_root = false
        },
        filesystem_watchers = {
            enable = true,
            debounce_delay = 50,
            ignore_dirs = { 'node_modules', 'build', 'out', 'x64', '.vs', '.git', '.svn', '.cache' },
        },
    })
    vim.api.nvim_set_keymap("n", "<leader>t", ":lua NvimTreeFocusCurrentBuffer()<CR>", { noremap = true })
end
