-- lua/plugins/editor.lua

local lazygit_term

return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        lazy = false, -- Recommended by neo-tree v3 so `nvim .` and Alpha's Config button hijack directories
        dependencies = {
            "nvim-lua/plenary.nvim",
            "echasnovski/mini.icons",
            "MunifTanjim/nui.nvim",
        },
        keys = {
            { "<leader>ee", "<cmd>Neotree toggle position=left<cr>", desc = "Sidebar" },
            { "<leader>ef", "<cmd>Neotree toggle position=float<cr>", desc = "Floating" },
            { "<leader>ew", "<cmd>Neotree toggle position=current<cr>", desc = "Netrw Style" },
        },
        opts = {
            close_if_last_window = true,
            popup_border_style = "rounded",
            window = {
                position = "left",
                width = 30,
            },
            filesystem = {
                filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
            },
        },
    },

    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        cmd = "Telescope",
        dependencies = {
            "nvim-lua/plenary.nvim",
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make",
                cond = function()
                    return vim.fn.executable("make") == 1
                        and (
                            vim.fn.executable("cc") == 1
                            or vim.fn.executable("gcc") == 1
                            or vim.fn.executable("clang") == 1
                        )
                end,
            },
        },
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
            { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find Buffers" },
            { "<leader>ut", "<cmd>Telescope colorscheme<cr>", desc = "Themes" },
        },
        config = function()
            local telescope = require("telescope")
            local actions = require("telescope.actions")

            telescope.setup({
                defaults = {
                    layout_strategy = "horizontal",
                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                        },
                    },
                    mappings = {
                        i = {
                            ["<C-j>"] = actions.move_selection_next,
                            ["<C-k>"] = actions.move_selection_previous,
                        },
                    },
                },
            })

            pcall(telescope.load_extension, "fzf")
        end,
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            win = {
                border = "single",
                padding = { 1, 2 },
            },
            layout = {
                spacing = 6,
            },
            spec = {
                { "<leader>c", group = "Code" },
                { "<leader>d", group = "Debug" },
                { "<leader>e", group = "Explorer" },
                { "<leader>f", group = "File / Find" },
                { "<leader>t", group = "Terminal" },
                { "<leader>u", group = "UI" },
                { "<leader>w", group = "Window" },
                { "<leader>x", group = "Diagnostics" },
            },
        },
    },

    {
        "akinsho/toggleterm.nvim",
        version = "*",
        cmd = { "ToggleTerm", "TermSelect" },
        keys = {
            { "<C-t>", "<cmd>ToggleTerm<cr>", desc = "Toggle Terminal" },
            { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Floating" },
            { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal" },
            { "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Vertical" },
            { "<leader>ts", "<cmd>TermSelect<cr>", desc = "Select Terminal" },
            {
                "<leader>tg",
                function()
                    if not lazygit_term then
                        local Terminal = require("toggleterm.terminal").Terminal
                        lazygit_term = Terminal:new({
                            cmd = "lazygit",
                            hidden = true,
                            direction = "float",
                            float_opts = {
                                border = "double",
                            },
                        })
                    end
                    lazygit_term:toggle()
                end,
                desc = "Lazygit",
            },
        },
        opts = {
            size = 20,
            open_mapping = [[<c-t>]],
            hide_numbers = true,
            shade_filetypes = {},
            shade_terminals = true,
            shading_factor = 2,
            start_in_insert = true,
            insert_mappings = true,
            persist_size = true,
            direction = "float",
            close_on_exit = true,
            shell = vim.o.shell,
            float_opts = {
                border = "curved",
                winblend = 0,
            },
            winbar = {
                enabled = true,
                name_formatter = function(term)
                    return term.name
                end,
            },
        },
    },

    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },

    {
        "utilyre/sentiment.nvim",
        version = "*",
        event = "VeryLazy",
        opts = {},
    },
}
