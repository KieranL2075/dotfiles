return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000, -- Load before all other plugins
	config = function()
		require("catppuccin").setup({
			flavor = "mocha",
			transparent_background = false,

			-- Base color overrides (backgrounds, shades)
			color_overrides = {
				all = {
					text = "#ffffff",
				},
				mocha = {
					base = "#131415",
					mantle = "#191A1B",
					mauve = "#b08ed5",
				},
			},

			-- Precise Highlight Group Overrides (Errors, Warnings, Whitespace/Spaces)
			highlight_overrides = {
				mocha = function(colors)
					return {
						Identifier = { fg = colors.White },
					}
				end,
			},
			styles = {
				comments = { "italic" },
				conditionals = { "bold" },
				loops = { "bold" },
				functions = { "bold" },
				keywords = { "bold" },
			},

			integrations = {
				cmp = true,
				gitsigns = true,
				treesitter = true,
				mason = true,
				native_lsp = {
					enabled = true,
					virtual_text = {
						errors = { "italic" },
						warnings = { "italic" },
					},
				},
				neotree = true,
				lualine = true,
			},
		})

		vim.cmd.colorscheme("catppuccin")
	end,
}
