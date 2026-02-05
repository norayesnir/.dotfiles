-- Enable EditorConfig with highest priority
vim.g.editorconfig = true

-- ShaDa fix for Windows
vim.opt.shada = "!,'100,<50,s10,h"
vim.opt.shadafile = vim.fn.stdpath("data") .. "/shada/main.shada"

-- General settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.fileformats = "unix,dos"
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")
vim.opt.updatetime = 50
vim.opt.ttimeoutlen = 5
vim.opt.colorcolumn = "80"
vim.g.mapleader = " "
vim.opt.mouse = ""

-- Disable all animations
vim.g.minianimate_disable = true
vim.g.snacks_animate = false
vim.g.lazyvim_animations = false
