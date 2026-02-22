return function()
	require("bufferline").setup {}
	vim.cmd [[
		set sessionoptions+=tabpages,globals " store tabpages and globals in session
	]]
	vim.api.nvim_set_keymap("n", "<a-a>", ":BufferLineCyclePrev<CR>", { noremap = true })
	vim.api.nvim_set_keymap("n", "<a-d>", ":BufferLineCycleNext<CR>", { noremap = true })
	-- buffer only current
	vim.api.nvim_set_keymap("n", "<a-o>", ":w|%bd|e#<CR>", { noremap = true })
end
