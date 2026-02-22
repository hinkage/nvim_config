function cmp_tabnine_setup()
    local tabnine = require('cmp_tabnine.config')
    tabnine:setup({
        max_lines = 1000,
        max_num_results = 20,
        sort = true,
        run_on_every_keystroke = true,
        snippet_placeholder = '..',
        ignored_file_types = {
            -- default is not to ignore
            -- uncomment to ignore in lua:
            -- lua = true
            text = true,
            gitignore = true
        },
        show_prediction_strength = true
    })
end

return function(use)
    use {
        'tzachar/cmp-tabnine',
        after = "nvim-cmp",
        run = 'powershell ./install.ps1',
        requires = 'hrsh7th/nvim-cmp'
    }
    cmp_tabnine_setup()
end
