return function()
    require("packer").startup(function(use)
        -- package manager
        use "wbthomason/packer.nvim"

        -- neovim dev
        use({
            "folke/neodev.nvim",
            config = require("plugin.config.neodev")()
        })

        -- lua cache
        use 'lewis6991/impatient.nvim'

        -- show key mapping
        use({
            "folke/which-key.nvim",
            config = require("plugin.config.whick-key")()
        })

        -- utility function
        use "nvim-lua/plenary.nvim"

        -- icons
        use "kyazdani42/nvim-web-devicons"

        use "tpope/vim-repeat"

        -- motion
        -- use {
        --     'phaazon/hop.nvim',
        --     branch = 'v2', -- optional but strongly recommended
        --     config = require("plugin.config.hop")
        -- }
        use({
            "kylechui/nvim-surround",
            tag = "*", -- Use for stability; omit to use `main` branch for the latest features
            config = require("plugin.config.nvim-surround")()
        })
        -- use({
        --     "ggandor/leap.nvim",
        --     config = require("plugin.config.leap")()
        -- })
        use({
            "justinmk/vim-sneak"
        })

        -- status line
        use {
            "nvim-lualine/lualine.nvim",
            config = require("plugin.config.lualine")()
        }

        -- buffer viewer
        -- use {
        --     'kdheepak/tabline.nvim',
        --     config = require("plugin.config.tabline")
        -- }
        use {
            'akinsho/bufferline.nvim',
            config = require("plugin.config.bufferline")()
        }

        -- code parser
        use({
            "nvim-treesitter/nvim-treesitter",
            config = require("plugin.config.nvim-treesitter")()
        })
        use "nvim-treesitter/nvim-treesitter-textobjects"

        -- code comment
        use {
            'numToStr/Comment.nvim',
            config = require("plugin.config.comment")()
        }

        -- require("plugin.config.neoformat")(use)
        use "mhartington/formatter.nvim"

        -- code show color
        use {
            'norcalli/nvim-colorizer.lua',
            config = require("plugin.config.nvim-colorizer")()
        }

        -- code colorsheme
        -- use {
        --     "ellisonleao/gruvbox.nvim",
        --     config = require("plugin.config.gruvbox")
        -- }
        -- vim.o.background = 'dark'

        use {
            'folke/tokyonight.nvim',
            config = require("plugin.config.tokyonight")()
        }

        -- code snippets
        use("rafamadriz/friendly-snippets")
        use("L3MON4D3/LuaSnip") -- Snippets plugin
        require("luasnip.loaders.from_vscode").lazy_load()

        -- AI completion

        -- code completion
        -- auto pair
        use({ 'windwp/nvim-autopairs' })
        -- auto tag
        use({ 'windwp/nvim-ts-autotag' })
        require('nvim-ts-autotag').setup()
        use("onsails/lspkind.nvim")
        use("hrsh7th/cmp-nvim-lsp")     -- LSP source for nvim-cmp
        use("saadparwaiz1/cmp_luasnip") -- Snippets source for nvim-cmp
        use("hrsh7th/cmp-buffer")
        -- use("ray-x/cmp-treesitter")
        use({
            "hrsh7th/nvim-cmp",
            config = function() end
        }) -- Autocompletion plugin

        -- code LSP
        use {
            "neovim/nvim-lspconfig", -- Collection of configurations for built-in LSP client
            config = function()
                local nvim_cmp_module = require("plugin.config/nvim-cmp")()
                require("plugin.config.nvim-lspconfig")(nvim_cmp_module)
            end
        }
        use { "williamboman/mason.nvim" }
        require("mason").setup()

        -- use({
        --     "glepnir/lspsaga.nvim",
        --     branch = "main",
        --     event = "LspAttach",
        --     after = 'nvim-lspconfig',
        --     config = require("plugin.config.lspsaga")()
        -- })

        -- code identifier highlight
        -- use {
        --     "RRethy/vim-illuminate",
        --     config = require("plugin.config.vim-illuminate")()
        -- }

        -- code argument highlight
        -- use {
        --     "m-demare/hlargs.nvim",
        --     config = require("plugin.config.hlargs")()
        -- }

        -- code debugger
        use {
            'mfussenegger/nvim-dap',
            config = require("plugin.config.dap")()
        }
        use {
            "rcarriga/nvim-dap-ui",
            requires = { "mfussenegger/nvim-dap" },
            config = require("plugin.config.dap-ui")()
        }

        -- file tree
        use {
            "kyazdani42/nvim-tree.lua",
            config = require("plugin.config.nvim-tree")()
        }

        -- fuzzy finder
        use {
            "nvim-telescope/telescope.nvim",
            config = require("plugin.config.telescope")()
        }

        -- marker
        -- require("plugin.config.harpoon")

        -- project manager
        use {
            'ahmedkhalf/project.nvim',
            config = require("plugin.config.project")()
        }

        -- session manager
        -- use {
        --     'jedrzejboczar/possession.nvim',
        --     requires = { 'nvim-lua/plenary.nvim' },
        --     config = function()
        --         require("plugin.config.possession")()
        --     end
        -- }

        -- terminal manager

        -- notification

        -- smooth scroll
        use({
            "karb94/neoscroll.nvim",
            config = function() require('neoscroll').setup() end
        })

        -- undo tree
        use({
            "mbbill/undotree",
            config = function()
                vim.api.nvim_set_keymap("n", "<leader>u", ':UndotreeToggle<CR>',
                    { noremap = true, silent = true })
            end
        })

        -- use({
        --     "olimorris/codecompanion.nvim",
        --     confit = function()
        --         require("codecompanion").setup({
        --             opts = {
        --                 log_level = "INFO", -- or "TRACE"
        --             }
        --         })
        --     end
        -- })
    end
    )
end
