return {
	"nvim-treesitter/nvim-treesitter",
	branch = "master",
	build = ":TSUpdate",
	config = function()
		-- List the parsers you want installed for your coursework and projects
		local ensure_installed = {
			"c",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"elixir",
			"heex",
			"javascript",
			"html",
			"python",
			"typescript",
			"java",
			"markdown",
			"antlr", -- Great for your compiler module
		}

		-- Automatically install any missing parsers on startup
		local status_ok, ts = pcall(require, "nvim-treesitter")
		if status_ok and ts.install then
			-- Filter out already installed parsers to avoid redundant updates
			local installed = ts.get_installed and ts.get_installed() or {}
			local to_install = vim.tbl_filter(function(parser)
				return not vim.tbl_contains(installed, parser)
			end, ensure_installed)

			if #to_install > 0 then
				ts.install(to_install)
			end
		end
	end,
	init = function()
		-- Enable native Tree-sitter highlighting and indentation for opened filetypes
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				pcall(vim.treesitter.start)
				-- Fall back safely if the Treesitter indent expression isn't available for a specific filetype
				pcall(function()
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end)
			end,
		})
	end,
}
