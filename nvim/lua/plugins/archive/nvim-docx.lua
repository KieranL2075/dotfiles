return {
	"DaanHessen/nvim-docx",
	lazy = false, -- must be loaded before you open a Word file
	opts = {
		-- Base directory for per-document workspaces (extracted images)
		-- temp_dir = vim.fn.stdpath("cache") .. "/nvim-docx",

		-- Markdown dialect ("markdown" or "gfm")
		-- markdown_format = "markdown",

		-- Delete a document's workspace when its buffer is closed
		-- auto_cleanup = true,

		-- Keep original styles, headers, footers, themes, and page setup on save
		-- preserve_styles = true,
	},
}
