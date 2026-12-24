-- lua/plugins/colorscheme.lua

return {
    {
        "nyoom-engineering/oxocarbon.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("oxocarbon")
        end,
    },
    {
        "doki-theme/doki-theme-vim",
        enabled = false,
    },
    {
        "4513ECHO/vim-colors-hatsunemiku",
        enabled = false,
    },
    {
        "folke/tokyonight.nvim",
        enabled = false,
    },
}
