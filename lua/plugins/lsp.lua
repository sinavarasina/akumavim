-- lua/plugins/lsp.lua

local servers = {
    lua_ls = {
        settings = {
            Lua = {
                runtime = {
                    version = "LuaJIT",
                },
                diagnostics = {
                    globals = { "vim" },
                },
                workspace = {
                    checkThirdParty = false,
                    library = {
                        vim.fn.expand("$VIMRUNTIME/lua"),
                        vim.fn.stdpath("config") .. "/lua",
                    },
                },
                telemetry = {
                    enable = false,
                },
                hint = {
                    enable = true,
                },
            },
        },
    },

    rust_analyzer = {
        settings = {
            ["rust-analyzer"] = {
                inlayHints = {
                    bindingModeHints = { enable = true },
                    chainingHints = { enable = true },
                    closureReturnTypeHints = { enable = "always" },
                    parameterHints = { enable = true },
                    typeHints = {
                        enable = true,
                        hideClosureInitialization = false,
                        hideNamedConstructor = false,
                    },
                    maxLength = 25,
                },
                checkOnSave = true,
                check = {
                    command = "clippy",
                    allFeatures = true,
                },
                cargo = {
                    allFeatures = true,
                    runBuildScripts = true,
                    autoreload = true,
                },
                procMacro = {
                    enable = true,
                },
                completion = {
                    autoimport = { enable = true },
                    postfix = { enable = true },
                    addCallParenthesis = true,
                },
                assist = {
                    importGranularity = "module",
                    importPrefix = "by_self",
                },
            },
        },
    },

    clangd = {
        cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
        },
        init_options = {
            usePlaceholders = true,
            completeUnimported = true,
            clangdFileStatus = true,
        },
    },

    ts_ls = {
        settings = {
            javascript = {
                inlayHints = {
                    includeInlayParameterNameHints = "all",
                    includeInlayFunctionParameterTypeHints = true,
                },
            },
            typescript = {
                inlayHints = {
                    includeInlayParameterNameHints = "all",
                    includeInlayFunctionParameterTypeHints = true,
                },
            },
        },
    },
}

return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {},
    },

    {
        "mason-org/mason-lspconfig.nvim",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            for name, cfg in pairs(servers) do
                vim.lsp.config(name, cfg)
            end

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "clangd",
                    "rust_analyzer",
                    "ts_ls",
                    "kotlin_lsp",
                },
                automatic_enable = {
                    exclude = { "kotlin_lsp" }, -- Managed exclusively by kotlin.nvim
                },
            })
        end,
    },
}
