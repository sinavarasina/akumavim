-- lua/config/autocmds.lua

local api = vim.api

local yank_group = api.nvim_create_augroup("UserYankHighlight", { clear = true })
api.nvim_create_autocmd("TextYankPost", {
    group = yank_group,
    callback = function()
        vim.hl.on_yank({ timeout = 200 })
    end,
})

local window_group = api.nvim_create_augroup("UserWindowManagement", { clear = true })
api.nvim_create_autocmd("VimResized", {
    group = window_group,
    command = "wincmd =",
})

local lsp_group = api.nvim_create_augroup("UserLspAttach", { clear = true })
api.nvim_create_autocmd("LspAttach", {
    group = lsp_group,
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
        end

        -- Buffer-local LSP Keymaps (complements Nvim 0.12 native grr/gri/grn/gra/grt/grx/gO/<C-s>)
        map("n", "gd", vim.lsp.buf.definition, "Go to Definition")
        map("n", "gD", vim.lsp.buf.declaration, "Go to Declaration")
        map("n", "K", vim.lsp.buf.hover, "Hover Documentation")
        map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
        map("n", "<leader>cn", vim.lsp.buf.rename, "Rename Symbol")
        map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")

        if client and client.name == "clangd" then
            map("n", "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch Header/Source")
        end

        if client and client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })

            map("n", "<leader>ui", function()
                local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
                vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
                vim.notify(
                    enabled and "Inlay Hints: OFF" or "Inlay Hints: ON",
                    enabled and vim.log.levels.WARN or vim.log.levels.INFO
                )
            end, "Toggle Inlay Hints")
        end
    end,
})
