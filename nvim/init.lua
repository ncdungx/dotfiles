local Plug = vim.fn['plug#']
vim.call('plug#begin')
Plug('windwp/nvim-autopairs')
Plug('rebelot/kanagawa.nvim')
Plug('lervag/vimtex')
Plug('hrsh7th/nvim-cmp')
Plug('micangl/cmp-vimtex')
Plug('nvim-lualine/lualine.nvim')
vim.call('plug#end')

vim.o.rnu = true
vim.o.nu = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.linebreak = true
vim.o.breakindent = true

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.vimtex_view_method = 'sioyek'

vim.cmd('nnoremap j gj')
vim.cmd('nnoremap k gk')
vim.cmd('nnoremap <leader>h :nohl<CR>')
vim.cmd('nnoremap <leader>e :Ex<CR>')
vim.cmd('nnoremap <leader>se :Sex<CR>')
vim.cmd('nnoremap <leader>ve :Vex<CR>')

require('kanagawa').setup({ statementStyle = {bold = true} })
vim.cmd.colorscheme('kanagawa')

local npairs = require('nvim-autopairs')
local Rule = require('nvim-autopairs.rule')
local cond = require('nvim-autopairs.conds')
npairs.setup()
npairs.add_rules({
	Rule('\\(', '\\)', 'tex'),
	Rule('\\[', '\\]', 'tex'),
	Rule('$', '$', 'tex')
		:with_pair(function()
			return vim.fn['vimtex#syntax#in_mathzone']() == 0
		end),
})
local apostrophe_rules = npairs.get_rules("'")
for _, rule in pairs(apostrophe_rules) do
	rule:with_pair(cond.not_filetypes({'tex'}))
end

local cmp = require('cmp')
cmp.setup({
	mapping = ({
		['<M-j>'] = cmp.mapping.select_next_item(),
		['<M-k>'] = cmp.mapping.select_prev_item(),
		['<CR>'] = cmp.mapping.confirm({select = true}),
		['<M-e>']= cmp.mapping.abort(),
		['<M-d>'] = cmp.mapping.scroll_docs(5),
		['<M-u>'] = cmp.mapping.scroll_docs(-5),
	}),
	formatting = {
		format = function(_, item)
			local MAX_LABEL_WIDTH = 20
			local content = item.abbr
			if #content > MAX_LABEL_WIDTH then
				item.abbr = vim.fn.strcharpart(content, 0, MAX_LABEL_WIDTH) .. '…'
			else
				item.abbr = content .. (' '):rep(MAX_LABEL_WIDTH - #content)
			end
			return item
		end
	},
})
cmp.setup.filetype('tex', {
	sources = {
		{name = 'vimtex'},
	},
})

local vie = '1033' -- US keyoard, US
local eng = '2057' -- US keyboard, UK
local current_kb = eng -- Start at eng
local function switch_im(kb)
	vim.fn.jobstart({'im-select.exe', kb}, {
		on_exit = function()
			current_kb = kb
		end
	})
end

vim.api.nvim_create_autocmd('UIEnter', { callback = function() switch_im(eng) end })
vim.api.nvim_create_autocmd('UILeave', { callback = function()switch_im(vie) end })
vim.api.nvim_create_autocmd('InsertEnter', { callback = function()switch_im(vie) end })
vim.api.nvim_create_autocmd('InsertLeave', { callback = function()switch_im(eng) end })
vim.api.nvim_create_autocmd('FocusLost', { callback = function()switch_im(vie) end })
vim.api.nvim_create_autocmd('FocusGained', { callback = function()switch_im(current_kb) end })

--vim.api.nvim_create_autocmd('BufEnter', {
--	pattern = {'*.tex'},
--	callback = function()
--		local is_tex_cmd = false
--		local tex_current_kb = 'eng'
--		vim.api.nvim_create_autocmd('InsertCharPre', {
--			callback = function()
--				local char = vim.v.char
--				if is_tex_cmd == true and not char:match('^[%w%-_]$') then
--					switch_im(tex_current_kb)
--					is_tex_cmd = false
--				end
--				if char == '\\' then
--					tex_current_kb = current_kb
--					switch_im(eng)
--					is_tex_cmd = true
--				end
--			end
--		})
--		vim.keymap.set('i', '<CR>', function()
--			if is_tex_cmd == true then
--				switch_im(tex_current_kb)
--				is_tex_cmd = false
--			end
--			return '<CR>'
--		end, {expr = true})
--	end
--})

require('lualine').setup({
	sections = {
		lualine_x = {'location'},
		lualine_z = {'encoding'}
	}
})

if vim.g.neovide then
	vim.o.guifont = 'Consolas:h11.25'
	--vim.g.neovide_position_animation_length = 0
	vim.g.neovide_cursor_animation_length = 0.05
	vim.g.neovide_cursor_trail_size = 0
	--vim.g.neovide_cursor_animate_in_insert_mode = true
	--vim.g.neovide_cursor_animate_command_line = true
	--vim.g.neovide_scroll_animation_far_lines = 0
	vim.g.neovide_scroll_animation_length = 0.05
end
