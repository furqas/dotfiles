vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number = true
o.relativenumber = true
o.mouse = "a"
o.clipboard = "unnamedplus"
o.ignorecase = true
o.smartcase = true
o.termguicolors = true
o.guicursor = "a:block-blinkwait700-blinkoff400-blinkon250"
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 6
o.splitright = true
o.splitbelow = true
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.undofile = true
o.autoread = true
o.updatetime = 250
o.wrap = false
o.sidescroll = 1
o.sidescrolloff = 8
o.scrollopt:append("hor")
o.fillchars = { diff = "╱", eob = " " }
o.diffopt:append({ "algorithm:histogram", "indent-heuristic", "linematch:60" })

local start = vim.fn.argv(0)
if start ~= "" and vim.fn.isdirectory(start) == 1 then
  vim.g.project_root = vim.fn.fnamemodify(start, ":p")
else
  vim.g.project_root = vim.fn.getcwd()
end

vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")
