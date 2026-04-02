return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
    opts = {
        ensure_installed = {
            "lua_ls",
            "html",
            "cssls",
            "ts_ls",
            "svelte",
            "tailwindcss",
            "gopls",
            "pyright",
        },
        automatic_enable = true,
    },
    config = function(_, opts)
        require("mason").setup()
        require("mason-lspconfig").setup(opts)

        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = { globals = { "vim" } },
                    telemetry = { enable = false },
                },
            },
        })

        vim.diagnostic.config({
            virtual_text = true,
            signs = true,
            underline = true,
            update_in_insert = false,
            severity_sort = true,
        })
    end,
}
