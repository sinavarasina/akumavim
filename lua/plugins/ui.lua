-- lua/plugins/ui.lua

return {
    {
        "echasnovski/mini.icons",
        version = false,
        lazy = true,
        opts = {},
        specs = {
            { "nvim-tree/nvim-web-devicons", enabled = false, optional = true },
        },
        init = function()
            package.preload["nvim-web-devicons"] = function()
                require("mini.icons").mock_nvim_web_devicons()
                return package.loaded["nvim-web-devicons"]
            end
        end,
    },

    {
        "goolord/alpha-nvim",
        event = "VimEnter",
        dependencies = { "echasnovski/mini.icons" },
        keys = {
            { "<leader>uh", "<cmd>Alpha<cr>", desc = "Homepage (Alpha)" },
        },
        config = function()
            local alpha = require("alpha")
            local dashboard = require("alpha.themes.dashboard")

            -- Akuma means Devil; logo inspired by FreeBSD & Touhou "Koakuma Ringo / Bad Apple".
            dashboard.section.header.val = {
                [[    @@                                      %%                                             ]],
                [[   %%@                                      @@@                                            ]],
                [[  %@%@                                      %%@@                                           ]],
                [[  @%@%                                      @@%%                                           ]],
                [[ %@%@@%%                                  #@%@@%%                                          ]],
                [[  %%@@%@@+                              *%@@@%@@                                           ]],
                [[  @@%@@%@%%@                          %@%@@@%@@@                                           ]],
                [[   %@@%@@@%% %@%@%@+          %@@%%@% *@@%@@%@%                                            ]],
                [[    @@@@% %@@%@@%@@@%@@%@@@%@@@%@@@%@%%@ +%@%@                                             ]],
                [[     %% %@%@@@%@%@%@@%@@@%%@@@%@%%@@@%@@%@ %%                                              ]],
                [[      @%@@@%@%@%@%@%@@%@@@@@%@@@@%%@@%@%@%%                                                ]],
                [[     @@%@@%@%@@@@@@@%@@%@@@%@@%@%@@@%@@%                                                   ]],
                [[     @%@@%%@@@%@@@@%@@@%@%@@@@@@@@%%@@%                                                    ]],
                [[    @%@@@@@@%%@@@%@@@%@@@@@@%@@@@@@@@%                        Powered by VI VI VI          ]],
                [[    @@@%@@%%@@%@@@@@%%@@%@@@@@%@%%@%@@                                   6  6  6           ]],
                [[    %%@@%%@%@@%@%@@%@@@@@@@@%@@@@@%@@@                        Release your Devil!!!        ]],
                [[    @@@%@@@@@@@%  AkumaVIM  %@@@@%@@@@                                                     ]],
                [[    @%@%@%@@%@@@@@%@%@@@%@@@@@@@%@%@@%%                                                    ]],
                [[    *@@@@@%@@@%@@%@%@@@%@@%@%@%@@%@@%%@@                                                   ]],
                [[     @@%%@@@%@@@%@@@@%@%%@%@@@@@%@%@@@@@@@                                                 ]],
                [[     *%@%@@@@@@@%@@@@@@@%@@@%@@%%@@@%@@%%@%@                                               ]],
                [[      @@@@%@@%%%@%%@%@%@@@@@@%@@@%%@@%%@@@@@                                               ]],
                [[       %%@@%@%@@@@@@%@@@@%%%@@%@@@@@@@@@@@%                                                ]],
                [[        @@@@@%@@%%@@@@%@@@%@@%%@@%@@%@%@@                                                  ]],
                [[         @%%@@@@@@%@@%@@@@@%@@@@%@@%%@%@% @                                                ]],
                [[          @@@%@%@%@@%@@@%@@@@@@%@@%@@@%% %%@@@                                             ]],
                [[            @%@@@@@@%@@@@%%%@%%@@@@@%@    @@@%%*                                           ]],
                [[              %%@@%%          @%%@@%        %%@%                                           ]],
                [[                                             %@@@                                          ]],
                [[                                             @%@@                                          ]],
                [[           %@  %@%@@@%%@@%@%                %@@@                                           ]],
                [[         :@@@@%%@@%@@@@%@@%@%@%@@%@      %@@@%%                                            ]],
                [[        @@%%@%@@              %@%%@@%%@@@@@%%                                              ]],
                [[       @@@%@=                                                                              ]],
                [[      +%=                                                                                  ]],
            }
            dashboard.section.header.opts.hl = "Type"

            dashboard.section.buttons.val = {
                dashboard.button("n", "  New file", "<cmd>enew<cr>"),
                dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<cr>"),
                dashboard.button("c", "  Config", "<cmd>e " .. vim.fn.stdpath("config") .. "<cr>"),
                dashboard.button("h", "󰋖  Cheatsheet", "<cmd>lua vim.ui.open('https://vim.rtorr.com/')<cr>"),
                dashboard.button("l", "󰒲  Lazy", "<cmd>Lazy<cr>"),
                dashboard.button("m", "  Mason", "<cmd>Mason<cr>"),
                dashboard.button("d", "  Health Check", "<cmd>checkhealth<cr>"),
                dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
            }
            dashboard.section.buttons.opts.hl = "Keyword"

            alpha.setup(dashboard.opts)
        end,
    },

    {
        "echasnovski/mini.statusline",
        version = false,
        opts = {},
    },

    {
        "rcarriga/nvim-notify",
        opts = {
            stages = "slide",
            render = "wrapped-compact",
            timeout = 3000,
            background_colour = "#000000",
            max_width = 100,
            top_down = true,
        },
        config = function(_, opts)
            local notify = require("notify")
            notify.setup(opts)
            vim.notify = notify
        end,
    },

    {
        "nvimdev/indentmini.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            char = "╎",
            only_current = true,
            exclude = {
                "alpha",
                "dashboard",
                "help",
                "lazy",
                "mason",
                "neo-tree",
                "nofile",
                "prompt",
                "qf",
                "TelescopePrompt",
                "terminal",
            },
        },
        config = function(_, opts)
            require("indentmini").setup(opts)

            local function set_indent_hl()
                vim.api.nvim_set_hl(0, "IndentLine", { fg = "#363A4F" })
                vim.api.nvim_set_hl(0, "IndentLineCurrent", { fg = "#545872" })
            end

            set_indent_hl()
            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("UserIndentMiniHl", { clear = true }),
                callback = set_indent_hl,
            })
        end,
    },

    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "VeryLazy",
        priority = 1000,
        opts = {
            preset = "powerline",
            transparent_bg = true,
        },
        config = function(_, opts)
            require("tiny-inline-diagnostic").setup(opts)
            vim.diagnostic.config({ virtual_text = false })
        end,
    },
}
