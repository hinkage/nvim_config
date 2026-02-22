return function()
    local previewers = require("telescope.previewers")
    require('telescope').setup {
        defaults = {
            file_ignore_patterns = {
                ".git",
                ".svn",
                ".idea",
                ".vs",
                "node_modules",
                "**/*.min.js",
                "build"
            },
            preview = {
                treesitter = false
            }
        }
    }
    vim.api.nvim_set_keymap(
        "n",
        "<leader>ff",
        "<cmd>lua require('telescope.builtin').find_files()<cr>",
        { noremap = true }
    )
    vim.api.nvim_set_keymap(
        "n",
        "<leader>fb",
        "<cmd>lua require('telescope.builtin').buffers()<cr>",
        { noremap = true }
    )
    vim.api.nvim_set_keymap(
        "n",
        "<leader>lg",
        "<cmd>lua require('telescope.builtin').live_grep()<cr>",
        { noremap = true }
    )
    vim.api.nvim_set_keymap(
        "n",
        "<leader>lb",
        "<cmd>lua require('telescope.builtin').live_grep({grep_open_files=true})<cr>",
        { noremap = true }
    )
    vim.api.nvim_set_keymap(
        "n",
        "<leader>r",
        "<cmd>lua require('telescope.builtin').resume()<cr>",
        { noremap = true }
    )
    vim.api.nvim_set_keymap(
        "n",
        "<leader>o",
        "<cmd>lua require('telescope.builtin').oldfiles()<cr>",
        { noremap = true }
    )
end
