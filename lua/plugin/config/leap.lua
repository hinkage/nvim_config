local function add_default_mappings()
    local a = {
        { { "n", "x", "o" }, "<a-s>", "<Plug>(leap-forward-to)" },
        { { "n", "x", "o" }, "<a-S>", "<Plug>(leap-backward-to)" },
        { { "x", "o" }, "<a-x>", "<Plug>(leap-forward-till)" },
        { { "x", "o" }, "<a-X>", "<Plug>(leap-backward-till)" },
        { { "n", "x", "o" }, "<a-g><a-s>", "<Plug>(leap-cross-window)" },
    };
    for _, item in ipairs(a) do
        local modes = item[1]
        local key = item[2]
        local cmd = item[3]
        for _, mode in ipairs(modes) do
            if ((vim.fn.mapcheck(key, mode) == "") and (vim.fn.hasmapto(cmd, mode) == 0)) then
                vim.keymap.set(mode, key, cmd, { silent = true, noremap = true })
            else
            end
        end
    end
    return nil
end

return function()
    -- add_default_mappings()
    require('leap').add_default_mappings()
    require('leap.user').set_repeat_keys('<leader>n', '<leader>p')
end
