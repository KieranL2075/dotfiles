return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
	},
	config = function()
		local telescope = require("telescope")
		telescope.setup({
			defaults = {
				path_display = { "smart" },
				mappings = {
					i = {
						["<C-k>"] = "move_selection_previous",
						["<C-j>"] = "move_selection_next",
					},
				},
			},
		})

		pcall(telescope.load_extension, "fzf")

		-- Keymaps
		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Fuzzy find files" })
		vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Fuzzy grep string across project" })
		vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find open buffers" })
		vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Find help tags" })

		-- Fuzzy find INSIDE current file (replaces standard `/`)
		vim.keymap.set("n", "/", builtin.current_buffer_fuzzy_find, { desc = "Fuzzy search in current buffer" })
	end,
}
