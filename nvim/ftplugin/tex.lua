--vim.cmd('inoremap ,, <plug>(vimtex-delim-close)')
--local im = require('im')
local is_tex_cmd = false
local current_im = nil

local function enter_tex_cmd()
	if is_tex_cmd == false then
		current_im = im.get_current_im()
		im.switch_im(im.eng)
		is_tex_cmd = true
	end
end

local function leave_tex_cmd()
	im.switch_im(current_im)
	is_tex_cmd = false
end

vim.api.nvim_create_autocmd('InsertCharPre', {
	buffer = 0,
	callback = function()
		local char = vim.v.char
		if char == '\\' then
			enter_tex_cmd()
		elseif is_tex_cmd == true and not char:match('^[%w%-_]$') then
			leave_tex_cmd()
		end
	end
})

vim.api.nvim_create_autocmd('InsertLeave', {
	buffer = 0,
	callback = function()
		is_tex_cmd = false
	end
})

vim.keymap.set('i', '<CR>', function()
	if is_tex_cmd == true then
		leave_tex_cmd()
	end
	return '<CR>'
end, {expr = true, buffer = 0})

vim.keymap.set('i', '<Tab>', function()
	if is_tex_cmd == true then
		leave_tex_cmd()
	end
	return '<Tab>'
end, {expr = true, buffer = 0})

