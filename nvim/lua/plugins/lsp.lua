return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"j-hui/fidget.nvim",
		-- "ray-x/lsp_signature.nvim",
	},
	config = function()
		-- Centralized languages module
		-- local langs = require("plugins.languages.languages")
		--
		-- require("fidget").setup({})
		-- require("lsp_signature").setup({
		-- 	bind = true,
		-- 	floating_window = true,
		-- 	hint_enable = false,
		-- 	handler_opts = {
		-- 		border = "rounded",
		-- 	},
		-- })
		require("mason").setup()
		-- ... rest of your existing config ...
		-- Centralized languages module
		local langs = require("plugins.languages.languages")

		require("fidget").setup({})
		require("mason").setup()

		-- Automatically install LSPs, formatters, and linters via Mason
		require("mason-tool-installer").setup({
			ensure_installed = langs.getAll,
			auto_update = false,
			run_on_start = true,
		})

		require("mason-lspconfig").setup({
			ensure_installed = langs.getAllLanguageNames,
			automatic_installation = true,
		})

		-- Global LSP attach autocommand for keymaps and features
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(args)
				local bufnr = args.buf
				local opts = { buffer = bufnr, remap = false }
				vim.keymap.set("n", "gd", function()
					vim.lsp.buf.definition()
				end, opts)
				vim.keymap.set("n", "K", function()
					vim.lsp.buf.hover()
				end, opts)
				vim.keymap.set("n", "<leader>vd", function()
					vim.diagnostic.open_float()
				end, opts)
				vim.keymap.set("n", "[d", function()
					vim.diagnostic.goto_next()
				end, opts)
				vim.keymap.set("n", "]d", function()
					vim.diagnostic.goto_prev()
				end, opts)
				vim.keymap.set("n", "<leader>vca", function()
					vim.lsp.buf.code_action()
				end, opts)
				vim.keymap.set("n", "<leader>vrr", function()
					vim.lsp.buf.references()
				end, opts)
				vim.keymap.set("n", "<leader>vrn", function()
					vim.lsp.buf.rename()
				end, opts)
			end,
		})
		local raw_jars = vim.fn.globpath(vim.fn.stdpath("data") .. "/mason", "**/*java.debug*.jar", true, true)

		local bundles = {}
		local seen = {}
		for _, path in ipairs(raw_jars) do
			local real = vim.fn.resolve(path)
			if not seen[real] then
				seen[real] = true
				table.insert(bundles, real)
			end
		end

		vim.lsp.config("jdtls", {
			init_options = {
				bundles = bundles,
			},
		})
		-- Native 0.11+ Activation: Enable all centralized languages natively
		for _, server_name in ipairs(langs.getAllLanguageNames) do
			vim.lsp.enable(server_name)
		end

		-- Inline diagnostic configurations
		vim.diagnostic.config({
			virtual_text = {
				prefix = "■",
				source = "if_many",
			},
			severity_sort = true,
			float = {
				border = "rounded",
				source = "always",
			},
		})
	end,
}
