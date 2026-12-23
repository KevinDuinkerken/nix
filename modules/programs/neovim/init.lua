-- General
vim.g.mapleader = " "

-- Interface
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"

-- Indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Navigation
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.mouse = ""

-- Editing
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.confirm = true

-- Theme
require("catppuccin").setup({
    flavour = "mocha",
    transparent_background = true,
})

vim.cmd.colorscheme("catppuccin-mocha")
