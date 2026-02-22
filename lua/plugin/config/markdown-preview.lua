return function(use)
	use({
		"iamcco/markdown-preview.nvim",
		run = function()
			vim.fn["mkdp#util#install"]()
		end
	})
	vim.keymap.set(
		'n',
		'<leader>m',
		':MarkdownPreviewToggle<cr>',
		{ noremap = true }
	)
end
