function cpp(dap)
    dap.adapters.codelldb = {
        type = 'server',
        port = "${port}",
        executable = {
            -- CHANGE THIS to your path!
            command = 'D:/All/DAP/codelldb-x86_64-windows/extension/adapter/codelldb.exe',
            args = { "--port", "${port}" },
            -- On windows you may have to uncomment this:
            detached = false,
        },
    }
    dap.configurations.cpp = {
        {
            name = "Launch file",
            type = "codelldb",
            request = "launch",
            terminal = "integrated",
            -- 2022-11-07 直接在C++源码中调用win32函数修改控制台输出的编码，终于解决了调试器窗口中的乱码问题
            -- SetConsoleOutputCP(65001);
            -- terminalPromptClear = { "chcp 65001" },
            program = function()
                return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
            end,
            cwd = '${workspaceFolder}',
            stopOnEntry = false,
        },
    }
end

function nodejs(dap)
    dap.adapters.node2 = {
        type = 'executable',
        command = 'node-debug2-adapter',
        args = { '' },
    }
    dap.configurations.javascript = {
        {
            name = 'Launch',
            type = 'node2',
            request = 'launch',
            program = '${file}',
            cwd = vim.fn.getcwd(),
            sourceMaps = true,
            protocol = 'inspector',
            console = 'integratedTerminal',
        },
    }
end

return function()
    local dap = require('dap')
    cpp(dap)
    nodejs(dap)
    vim.cmd [[
		nnoremap <silent> <F7> <Cmd>lua require'dap'.step_into()<CR>
		nnoremap <silent> <F8> <Cmd>lua require'dap'.step_over()<CR>
		nnoremap <silent> <F9> <Cmd>lua require'dap'.step_out()<CR>
		nnoremap <silent> <F10> <Cmd>lua require'dap'.continue()<CR>
		nnoremap <silent> <leader>db <Cmd>lua require'dap'.toggle_breakpoint()<CR>
		nnoremap <silent> <leader>dr <Cmd>lua require'dap'.repl.open()<CR>
		nnoremap <silent> <leader>dl <Cmd>lua require'dap'.run_last()<CR>
	]]
end
