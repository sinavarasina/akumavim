-- lua/config/keymaps.lua

local map = vim.keymap.set

-- Clear Search Highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear Search Highlight" })

-- Terminal Normal Mode
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Enter Normal Mode" })

-- Split Navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to Left Split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to Below Split" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to Above Split" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to Right Split" })

-- Window Resize
map("n", "<A-k>", "<cmd>resize +2<cr>", { desc = "Increase Height" })
map("n", "<A-j>", "<cmd>resize -2<cr>", { desc = "Decrease Height" })
map("n", "<A-l>", "<cmd>vertical resize +2<cr>", { desc = "Increase Width" })
map("n", "<A-h>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Width" })

-- Window Management
map("n", "<leader>wv", "<C-w>v", { desc = "Vertical Split" })
map("n", "<leader>wh", "<C-w>s", { desc = "Horizontal Split" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize Windows" })
map("n", "<leader>wr", "<C-w>R", { desc = "Rotate Windows" })

-- Buffer Navigation
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })

-- File Operations
map("n", "<leader>fw", "<cmd>w<cr>", { desc = "Write" })
map("n", "<leader>fW", "<cmd>wa<cr>", { desc = "Write All" })
map("n", "<leader>fS", "<cmd>SudoWrite<cr>", { desc = "Write as Root" })
map("n", "<leader>fq", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<leader>fQ", "<cmd>qa!<cr>", { desc = "Quit All (Force)" })

-- Diagnostics (uses Nvim 0.12 built-in [d / ]d / [D / ]D / <C-w>d)
map("n", "<leader>xd", vim.diagnostic.setloclist, { desc = "Diagnostics Location List" })
map("n", "<leader>xe", vim.diagnostic.open_float, { desc = "Diagnostic Float" })
