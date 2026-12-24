-- lua/plugins/kotlin.lua

return {
    {
        "AlexandrosAlexiou/kotlin.nvim",
        ft = { "kotlin" },
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
        },
        opts = {
            jvm_args = {
                "-Xmx4g",
            },
            inlay_hints = {
                enabled = true,
                parameters_compiled = false,
                call_chains = true,
            },
        },
    },
}
