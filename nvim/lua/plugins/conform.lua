return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>mp",
            function()
                require("conform").format({ async = true, lsp_fallback = true })
            end,
            mode = "",
            desc = "[M]ake [P]retty (Format buffer)",
        },
    },
    config = function()
        -- Pull the configuration dynamically from your centralized languages module
        local langs = require("plugins.languages.languages")

        require("conform").setup({
            -- If languages.lua exports a formatter mapping, use it directly. 
            -- Otherwise, conform falls back to lsp_fallback automatically per buffer.
            formatters_by_ft = langs.formatters_by_ft or {},
            format_on_save = {
                timeout_ms = 500,
                lsp_fallback = true,
            },
        })
    end,
}
