local opt = vim.opt

opt.expandtab = true
opt.smarttab = true
opt.smartindent = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

opt.number = true
opt.numberwidth = 2
opt.fillchars = { eob = " " }

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.mouse = "a"
opt.wrap = true

opt.undofile = true
opt.swapfile = false
opt.fileencoding = "utf-8"
opt.clipboard = "unnamedplus"

opt.timeoutlen = 500

vim.cmd("syntax on")
