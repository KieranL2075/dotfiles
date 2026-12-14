return {
    "danymat/neogen",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    config = function()
        local neogen = require("neogen")
        neogen.setup({
            enabled = true,
            languages = {
                java = {
                    template = {
                        annotation_convention = "javadoc",
                    },
                },
            },
        })

        -- Keymap to generate annotations: Press <leader>nf anywhere on a function
        vim.keymap.set("n", "<leader>nf", function()
            neogen.generate()
        end, { desc = "Generate function annotation" })
    end,
}
