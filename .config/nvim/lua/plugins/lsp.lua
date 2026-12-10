return {
    {
        "williamboman/mason.nvim",
        opts = {},
    },
    {
        "williamboman/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                "bashls",
                "clangd",
                "lemminx",
                "lua_ls",
                "pyright",
                "ruff",
            },
        },
        lazy = false,
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            local configs = {
                bashls = {
                    cmd = { "bash-language-server", "start" },
                    filetypes = { "bash", "sh" },
                },
                lua_ls = {
                    settings = {
                        Lua = {
                            diagnostics = {
                                globals = { "vim" },
                            },
                        },
                    },
                },
                pyright = {
                    analysis = {
                        autoImportCompletions = true,
                    },
                    disableOrganizeImports = true,
                },
                ruff = {
                    init_options = {
                        settings = {
                            lint = {
                                ignore = { "UP006", "UP007", "UP035", "UP045" },
                                extendSelect = { "COM818" },
                            },
                        },
                    },
                },
            }
            for _, server in ipairs(require("mason-lspconfig").get_installed_servers()) do
                vim.lsp.config(server, configs[server] or {})
            end
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            highlight = {
                enable = true,
            },
            indent = {
                enable = true,
            },
        },
        build = ":TSUpdate",
    },
}
