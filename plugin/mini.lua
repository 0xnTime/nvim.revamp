vim.pack.add({ 'https://github.com/nvim-mini/mini.nvim' })
require('mini.surround').setup()
local MiniPick = require('mini.pick')
MiniPick.setup({
	source = {
		show = function(buf_id, items, query)
			MiniPick.default_show(buf_id, items, query, { show_icons = false })
		end,
	},
	window = {
		config = function()
			local height = math.floor(0.4 * vim.o.lines)
			local width = math.floor(0.47 * vim.o.columns)
			return {
				anchor = 'NW',
				height = height,
				width = width,
				row = math.floor(0.5 * (vim.o.lines - height)),
				col = math.floor(0.5 * (vim.o.columns - width)),
				border = 'rounded',
			}
		end,
		prompt_prefix = '> ',
		prompt_caret = '█',
	},
})

vim.api.nvim_create_autocmd('User', {
	pattern = 'MiniPickStart',
	callback = function()
		local win = MiniPick.get_picker_state().windows.main
		if not (win and vim.api.nvim_win_is_valid(win)) then return end
		vim.wo[win].signcolumn = 'yes:1'
		vim.wo[win].statuscolumn = "%{%v:relnum == 0 ? '%#MiniPickCaret#▌%* ' : '  '%}"
	end,
})

require('mini.ai').setup()
require('mini.notify').setup()
require('mini.icons').setup()
require('mini.pairs').setup()
require('mini.hipatterns').setup()
require('mini.cursorword').setup()
require('mini.trailspace').setup()

vim.keymap.set("n", "<leader>ff", "<cmd>Pick files<cr>")
vim.keymap.set("n", "<leader>fg", "<cmd>Pick grep_live<cr>")
vim.keymap.set("n", "<leader>fb", "<cmd>Pick buffers<cr>")
vim.keymap.set("n", "<leader>fh", "<cmd>Pick help<cr>")
