vim.pack.add({
	'https://github.com/NvimTeX/vimtex',
	'https://github.com/rebelot/kanagawa.nvim',
})

vim.o.rnu = true
vim.o.nu = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.pumheight = 10
vim.o.pummaxwidth= 30
vim.o.complete = 'o,.,w,b,u,t'
vim.o.completeopt = 'fuzzy,menuone,noselect,popup'
vim.o.autocomplete = true

vim.cmd.colorscheme('kanagawa')

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set({'n', 'v'}, 'j', 'gj')
vim.keymap.set({'n', 'v'}, 'k', 'gk')
vim.keymap.set('n', '<leader>h', '<cmd>nohl<CR>')
vim.keymap.set({'n', 'i'}, '<C-s>', '<cmd>update<CR>')
vim.keymap.set({'v'}, '<C-S-c>', '"+y')
vim.keymap.set({'n'}, '<C-S-v>', '"+p')
vim.keymap.set({'i'}, '<C-S-v>', '<C-o>"+p')

im = {
	vie = '1033',	-- US-US
	eng = '2057',	-- US-UK

	switch_im = function(im)
		vim.system({'im-select.exe', im}):wait()
	end,
}

vim.api.nvim_create_autocmd('UIEnter', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('InsertEnter', { callback = function() im.switch_im(im.vie) end })
vim.api.nvim_create_autocmd('InsertLeave', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('CmdlineLeave', { callback = function() im.switch_im(im.eng) end })

if vim.g.neovide then
	vim.o.guifont = 'Consolas:h11'
	vim.g.neovide_position_animation_length = 0.1
	vim.g.neovide_cursor_animation_length = 0.1
	vim.g.neovide_scroll_animation_length = 0.1
	vim.g.neovide_cursor_trail_size = 0
	vim.g.neovide_cursor_animate_in_insert_mode = false
	vim.g.neovide_cursor_animate_command_line = false
	vim.g.neovide_scroll_animation_far_lines = 0
end
