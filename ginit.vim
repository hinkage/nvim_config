" Enable Mouse
set mouse=a

if exists("g:neovide")
" for neovide
	let g:neovide_refresh_rate=60
	let g:neovide_refresh_rate_idle=5
	let g:neovide_transparency=1.0
	let g:neovide_scroll_animation_length=0
	let g:neovide_cursor_animation_length=0  " seconds
	let g:neovide_cursor_trail_size=0.382
    let g:neovide_fullscreen = v:false
	let g:neovide_remember_window_size = v:false
	set guifont=Source\ Code\ Pro:h14
else
" for neovim-qt
	" Set Editor Font
	if exists(':GuiFont')
		" Use GuiFont! to ignore font errors
		GuiFont! SauceCodePro\ Nerd\ Font:h14
	endif

	" Disable GUI Tabline
	if exists(':GuiTabline')
		GuiTabline 0
	endif

	" Disable GUI Popupmenu
	if exists(':GuiPopupmenu')
		GuiPopupmenu 0
	endif

	" Enable GUI ScrollBar
	if exists(':GuiScrollBar')
		GuiScrollBar 1
	endif

	" Right Click Context Menu (Copy-Cut-Paste)
	nnoremap <silent><RightMouse> :call GuiShowContextMenu()<CR>
	inoremap <silent><RightMouse> <Esc>:call GuiShowContextMenu()<CR>
	xnoremap <silent><RightMouse> :call GuiShowContextMenu()<CR>gv
	snoremap <silent><RightMouse> <C-G>:call GuiShowContextMenu()<CR>gv
endif

