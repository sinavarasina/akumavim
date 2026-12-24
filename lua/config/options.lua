-- lua/config/options.lua

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

-- UI & Appearance
opt.number = true
opt.relativenumber = true
opt.termguicolors = true
opt.background = "dark"
opt.cursorline = true
opt.signcolumn = "yes"
opt.winborder = "rounded"
opt.scrolloff = 8
opt.shortmess:append("sI")
opt.fillchars:append({ eob = " " })

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Indentation & Wrapping
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.wrap = false

-- Native Treesitter Folding
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Search
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Behavior
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.swapfile = false
opt.updatetime = 250
opt.timeoutlen = 300
