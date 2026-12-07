vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})
require("rose-pine").setup({
	styles = {
		transparency = true
	},
	highlight_groups = {
		CurSearch = { fg = "base", bg = "leaf", inherit = false },
		Search = { fg = "text", bg = "leaf", blend = 20, inherit = false },

		-- mini.pick, styled like rose-pine's telescope example
		MiniPickNormal = { fg = "subtle", bg = "none", inherit = false },
		MiniPickBorder = { fg = "highlight_high", bg = "none", inherit = false },
		MiniPickBorderBusy = { fg = "gold", bg = "none", inherit = false },
		MiniPickBorderText = { fg = "muted", bg = "none", inherit = false },
		MiniPickPrompt = { fg = "text", bg = "none", inherit = false },
		MiniPickPromptPrefix = { fg = "text", bg = "none", bold = true, inherit = false },
		MiniPickPromptCaret = { fg = "muted", bg = "none", inherit = false },
		MiniPickMatchCurrent = { fg = "text", bg = "none", bold = true, inherit = false },
		MiniPickMatchRanges = { fg = "rose", inherit = false },
		MiniPickMatchMarked = { fg = "iris", bg = "none", inherit = false },
		MiniPickHeader = { fg = "foam", bg = "none", inherit = false },
		MiniPickCaret = { fg = "rose", bg = "none", inherit = false },
	},
})

vim.cmd("colorscheme rose-pine")
