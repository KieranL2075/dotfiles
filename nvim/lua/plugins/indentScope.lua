return {
	"nvim-mini/mini.indentscope",
	version = false,
	event = "BufReadPre",
	opts = function()
		return {
			symbol = "│",
			draw = {
				delay = 0,
				animation = require("mini.indentscope").gen_animation.none(),
			},
			options = {
				try_as_border = false,
			},
		}
	end,
	config = function(_, opts)
		require("mini.indentscope").setup(opts)
		vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#FAB388" })
	end,
}
