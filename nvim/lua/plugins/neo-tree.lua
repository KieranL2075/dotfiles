return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("neo-tree").setup({
			filesystem = {
				filtered_items = {
					visible = false, -- Controls initial state of hidden files
					hide_dotfiles = true,
					hide_gitignored = true,
				},
				window = {
					mappings = {
						["."] = "toggle_hidden", -- Press '.' in neo-tree to toggle hidden files on/off
						["<leader><CR>"] = "open_vsplit", -- Open in virticle split
						["<leader><SPACE>"] = "open_split", -- open in horizontal split
					},
				},
			},
		})

		vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle File Explorer" })
	end,
}
