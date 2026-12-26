local Plug = vim.fn['plug#']
vim.call('plug#begin')
Plug('rebelot/kanagawa.nvim')
Plug('windwp/nvim-autopairs')
Plug('lervag/vimtex', { tag = 'v2.18' })
Plug('hrsh7th/nvim-cmp')
Plug('micangl/cmp-vimtex')
Plug('L3MON4D3/LuaSnip')
Plug('saadparwaiz1/cmp_luasnip')
Plug('rafamadriz/friendly-snippets')
vim.call('plug#end')

vim.cmd([[
set rnu
set nu
set ignorecase
set smartcase
set linebreak
set breakindent

filetype plugin indent on
syntax enable

let g:mapleader = ' '
let g:maplocalleader = ' '
let g:vimtex_view_method = 'zathura'

nnoremap j gj
nnoremap k gk
nnoremap <silent> <leader>h :nohl<CR>
inoremap <silent> <C-s> <C-o>:update<CR>
nnoremap <silent> <C-s> :update<CR>

colorscheme kanagawa
]])

require('nvim-autopairs').setup({})

local luasnip = require('luasnip')
require('luasnip.loaders.from_vscode').lazy_load()

local cmp = require('cmp')
cmp.setup({
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},
	mapping = ({
		['<M-j>'] = cmp.mapping.select_next_item(),
		['<M-k>'] = cmp.mapping.select_prev_item(),
		['<CR>'] = cmp.mapping.confirm({select = true}),
		['<M-e>']= cmp.mapping.abort(),
		['<M-d>'] = cmp.mapping.scroll_docs(5),
		['<M-u>'] = cmp.mapping.scroll_docs(-5),
		['<C-Space>'] = cmp.mapping.complete(),

		['<Tab>'] = cmp.mapping(function (fallback)
			if luasnip.expand_or_locally_jumpable() then
				luasnip.expand_or_jump()
			else
				fallback()
			end
		end, {'i', 's'}),

		['<S-Tab>'] = cmp.mapping(function (fallback)
			if luasnip.locally_jumpable(-1) then
				luasnip.jump(-1)
			else
				fallback()
			end
		end, {'i', 's'}),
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
	sources = {
		{name = 'nvim_lsp'},
		{name = 'luasnip'},
		{name = 'buffer'},
		{name = 'vimtex'},
	},
})

im = {
	vie = '1033', -- US-US keyboard
	eng = '2057', -- US-UK keyboard
	get_current_im = function()
		local res = vim.system({'im-select.exe'}, {text = true}):wait()
		if res.stdout == '1033\n' then
			return im.vie
		else
			return im.eng
		end
	end,
	switch_im = function(im)
		vim.system({'im-select.exe', im})
	end,
}

vim.api.nvim_create_autocmd('UIEnter', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('UILeave', { callback = function() im.switch_im(im.vie) end })
vim.api.nvim_create_autocmd('InsertEnter', { callback = function() im.switch_im(im.vie) end })
vim.api.nvim_create_autocmd('InsertLeave', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('CmdlineEnter', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('CmdlineLeave', { callback = function() im.switch_im(im.eng) end })
vim.api.nvim_create_autocmd('FocusLost', { callback = function() im.switch_im(im.vie) end })
vim.api.nvim_create_autocmd('FocusGained', {
	callback = function()
		if vim.api.nvim_get_mode().mode == 'i' then
			im.switch_im(im.vie)
		else
			im.switch_im(im.eng)
		end
	end
})
