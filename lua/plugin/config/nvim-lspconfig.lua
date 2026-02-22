local function has_value(tab, val)
    for _, value in ipairs(tab) do
        if value == val then
            return true
        end
    end
    return false
end

return function(nvim_cmp_module)
    -- Use an on_attach function to only map the following keys
    -- after the language server attaches to the current buffer
    function common_on_attach(client, bufnr)
        -- Enable completion triggered by <c-x><c-o>
        vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

        local opts = { noremap = true, silent = true }
        local bufopts = { noremap = true, silent = true, buffer = bufnr }
        vim.keymap.set('n', '<leader>co', '<cmd>LSoutlineToggle<cr>', opts)
        -- vim.keymap.set('n', '<leader>cd', '<cmd>Lspsaga show_line_diagnostics<cr>', opts)
        -- vim.keymap.set('n', '[e', '<cmd>Lspsaga diagnostic_jump_prev<cr>', opts)
        -- vim.keymap.set('n', ']e', '<cmd>Lspsaga diagnostic_jump_next<cr>', opts)
        -- vim.keymap.set('n', 'gd', '<cmd>Lspsaga peek_definition<cr>', opts)
        -- vim.keymap.set('n', 'K', '<cmd>Lspsaga hover_doc<cr>', opts)
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', '<leader>cr', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', '<leader>cs', vim.lsp.buf.signature_help, bufopts)
        vim.keymap.set('n', '<leader>ct', vim.lsp.buf.type_definition, bufopts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
        -- 跳转到下一个诊断
        vim.keymap.set('n', ']e', vim.diagnostic.goto_next, { noremap = true, silent = true })
        -- 跳转到上一个诊断
        vim.keymap.set('n', '[e', vim.diagnostic.goto_prev, { noremap = true, silent = true })
        -- Mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        -- vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
        -- vim.keymap.set('n', '<space>f', vim.lsp.buf.code_action, bufopts)
        -- vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, bufopts)
        -- vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
        vim.keymap.set('n', '<leader>wl',
            function()
                print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
            end,
            bufopts
        )
    end

    local lsp_flags = {
        debounce_text_changes = 150,
    }

    local lspconfig = require('lspconfig')

    local servers = {
        'html', 'cssls', 'jsonls',
        'clangd', 'rust_analyzer'
    }
    for _, server in ipairs(servers) do
        lspconfig[server].setup {
            root_dir = lspconfig.util.root_pattern('.git', '.svn', 'package.json', '.clangd'),
            on_attach = common_on_attach,
            capabilities = nvim_cmp_module.get(),
            flags = lsp_flags
        }
    end

    lspconfig['pylsp'].setup {
        root_dir = lspconfig.util.root_pattern('.git', '.svn', 'package.json', '.clangd'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags,
        settings = {
            pylsp = {
                plugins = {
                    pyflakes = { enabled = false },
                    pycodestyle = {
                        enabled = false,
                        ignore = { 'F403', 'F405' },
                    },
                }
            }
        }
    }

    -- 'eslint',
    -- lspconfig.eslint.setup({
    --     --- ...
    --     on_attach = function(client, bufnr)
    --         vim.api.nvim_create_autocmd("BufWritePre", {
    --             buffer = bufnr,
    --             command = "EslintFixAll",
    --         })
    --     end,
    -- })

    lspconfig.lua_ls.setup {
        on_init = function(client)
            local path = client.workspace_folders[1].name
            if vim.loop.fs_stat(path .. '/.luarc.json') or vim.loop.fs_stat(path .. '/.luarc.jsonc') then
                return
            end
            client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
                runtime = {
                    -- Tell the language server which version of Lua you're using
                    -- (most likely LuaJIT in the case of Neovim)
                    version = 'LuaJIT'
                },
                -- Make the server aware of Neovim runtime files
                workspace = {
                    checkThirdParty = false,
                    library = {
                        vim.env.VIMRUNTIME
                        -- Depending on the usage, you might want to add additional paths here.
                        -- "${3rd}/luv/library"
                        -- "${3rd}/busted/library",
                    }
                    -- or pull in all of 'runtimepath'. NOTE: this is a lot slower
                    -- library = vim.api.nvim_get_runtime_file("", true)
                }
            })
        end,
        settings = {
            Lua = {}
        },
        root_dir = lspconfig.util.root_pattern('.git', '.svn'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags
    }

    -- html
    lspconfig.powershell_es.setup {
        cmd = { 'powershell', '-NoLogo', '-NoProfile', '-Command',
            "D:/All/LSP/PowerShellEditorServices/PowerShellEditorServices/Start-EditorServices.ps1 -BundledModulesPath D:/All/LSP/PowerShellEditorServices -LogPath $SESSION_TEMP_PATH/logs.log -SessionDetailsPath $SESSION_TEMP_PATH/session.json -FeatureFlags @() -AdditionalModules @() -HostName 'My Client' -HostProfileId 'myclient' -HostVersion 1.0.0 -Stdio -LogLevel Normal" },
        root_dir = lspconfig.util.root_pattern('.git', '.svn'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags
    }

    -- tsserver
    local function tsserver_organize_import()
        local params = {
            command = "_typescript.organizeImports",
            arguments = { vim.api.nvim_buf_get_name(0) },
            title = ""
        }
        vim.lsp.buf.execute_command(params)
    end

    -- https://github.com/microsoft/TypeScript/blob/main/src/compiler/diagnosticMessages.json
    local ts_ingore_codes = { 2339, 2686, 7016, 7043, 7044, 7045, 7046, 7047, 7048, 7049, 7050 }
    -- local ts_ingore_codes = {}
    lspconfig.ts_ls.setup({
        cmd = { "typescript-language-server", "--stdio" },
        root_dir = lspconfig.util.root_pattern('.git', '.svn', 'package.json'),
        on_attach = function(client, bufnr)
            common_on_attach(client, bufnr)
            -- 过滤
            client.handlers["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
                local filtered = {}
                -- print(vim.inspect(result.diagnostics))
                if result.diagnostics ~= nil then
                    for _, diagnostic in ipairs(result.diagnostics) do
                        if has_value(ts_ingore_codes, diagnostic.code) then
                        else
                            table.insert(filtered, diagnostic)
                        end
                    end
                end
                result.diagnostics = filtered
                return vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx, config)
            end
        end,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags,
        commands = {
            JSOrganizeImports = {
                tsserver_organize_import,
                description = "Organize import"
            }
        },
    })
    -- PowserShell
    lspconfig.powershell_es.setup {
        cmd = { 'powershell', '-NoLogo', '-NoProfile', '-Command',
            "D:/All/LSP/PowerShellEditorServices/PowerShellEditorServices/Start-EditorServices.ps1 -BundledModulesPath D:/All/LSP/PowerShellEditorServices -LogPath $SESSION_TEMP_PATH/logs.log -SessionDetailsPath $SESSION_TEMP_PATH/session.json -FeatureFlags @() -AdditionalModules @() -HostName 'My Client' -HostProfileId 'myclient' -HostVersion 1.0.0 -Stdio -LogLevel Normal" },
        root_dir = lspconfig.util.root_pattern('.git', '.svn'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags
    }
    -- vue volar
    lspconfig.volar.setup {
        init_options = {
            typescript = {
                tsdk = 'node_modules/typescript/lib'
            }
        },
        root_dir = lspconfig.util.root_pattern('.git', '.svn', 'package.json', '.clangd'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags
    }
    -- GLSL
    lspconfig.glsl_analyzer.setup {
        root_dir = lspconfig.util.root_pattern('.git', '.svn'),
        on_attach = common_on_attach,
        capabilities = nvim_cmp_module.get(),
        flags = lsp_flags
    }
end
