return function()
    require("nvim-treesitter.install").command_extra_args = {
        curl = { "--proxy", "socks5:127.0.0.1:1080" },
    }
    require 'nvim-treesitter.configs'.setup {
        -- A list of parser names, or "all"
        ensure_installed      = {
            "cpp",
            "rust",
            "java",
            "python",
            "html",
            "css",
            "scss",
            "javascript",
            "typescript",
            "tsx",
            "comment",
            "lua",
            "markdown",
            "bash",
            "glsl"
        }, -- Install parsers synchronously (only applied to `ensure_installed`)
        ignore_install        = { "c", "cmake" },
        sync_install          = false,
        -- Automatically install missing parsers when entering buffer
        auto_install          = false,
        highlight             = {
            -- `false` will disable the whole extension
            enable = true,
            -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
            -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
            -- the name of the parser)
            -- list of language that will be disabled
            -- disable = { "c", "rust" },
            disable = function(lang, buf)
                local max_filesize = 100 * 1024 -- 100 KB
                local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                if ok and stats and stats.size > max_filesize then
                    return true
                end
            end,
            -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
            -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
            -- Using this option may slow down your editor, and you may see some duplicate highlights.
            -- Instead of true it can also be a list of languages
            additional_vim_regex_highlighting = true,
        },
        indent                = {
            enable = false
        },
        incremental_selection = {
            enable = false,
            keymaps = {
                init_selection = "gnn",
                node_incremental = "gni",
                node_decremental = "gnd",
                scope_incremental = "gsi",
            },
        },
        textobjects           = {
            select = {
                enable = true,

                -- Automatically jump forward to textobj, similar to targets.vim
                lookahead = true,

                keymaps = {
                    -- You can use the capture groups defined in textobjects.scm
                    ["af"] = "@function.outer",
                    ["if"] = "@function.inner",
                    ["ac"] = "@class.outer",
                    -- You can optionally set descriptions to the mappings (used in the desc parameter of
                    -- nvim_buf_set_keymap) which plugins like which-key display
                    ["ic"] = { query = "@class.inner" },
                },
                -- You can choose the select mode (default is charwise 'v')
                --
                -- Can also be a function which gets passed a table with the keys
                -- * query_string: eg '@function.inner'
                -- * method: eg 'v' or 'o'
                -- and should return the mode ('v', 'V', or '<c-v>') or a table
                -- mapping query_strings to modes.
                selection_modes = {
                    ["@parameter.outer"] = 'v', -- charwise
                    ["@function.outer"] = 'v', -- linewise
                    ["@class.outer"] = 'v',
                    ["@statement.outer"] = 'v'
                },
                -- If you set this to `true` (default is `false`) then any textobject is
                -- extended to include preceding or succeeding whitespace. Succeeding
                -- whitespace has priority in order to act similarly to eg the built-in
                -- `ap`.
                --
                -- Can also be a function which gets passed a table with the keys
                -- * query_string: eg '@function.inner'
                -- * selection_mode: eg 'v'
                -- and should return true of false
                include_surrounding_whitespace = false,
            },
            move = {
                enable = true,
                set_jumps = true, -- whether to set jumps in the jumplist
                goto_previous_start = {
                    ["[af"] = { query = "@function.outer", desc = "Move to previous function start" },
                    ["[ac"] = { query = "@class.outer", desc = "Move to previous class start" },
                },
                goto_previous_end = {
                    ["[aF"] = { query = "@function.outer", desc = "Move to previous function end" },
                    ["[aC"] = { query = "@class.outer", desc = "Move to previous class end" },
                },
                goto_next_start = {
                    ["]af"] = { query = "@function.outer", desc = "Move to next function start" },
                    ["]ac"] = { query = "@class.outer", desc = "Move to next class start" },
                },
                goto_next_end = {
                    ["]aF"] = { query = "@function.outer", desc = "Move to next function start" },
                    ["]aC"] = { query = "@class.outer", desc = "Move to next class start" },
                },
            },
            lsp_interop = {
                enable = true,
                border = 'none',
                peek_definition_code = {
                    ["<space>af"] = "@function.outer",
                    ["<space>ac"] = "@class.outer",
                },
            },
        },
    }

    ---WORKAROUND
    vim.api.nvim_create_autocmd({
        'BufAdd',
    }, {
        group = vim.api.nvim_create_augroup('TS_FOLD_WORKAROUND', {}),
        callback = function()
            vim.opt.foldmethod = 'expr'
            vim.opt.foldexpr   = 'nvim_treesitter#foldexpr()'
            vim.opt.foldlevel  = 99
        end
    })
    ---ENDWORKAROUND
end
