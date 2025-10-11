-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt

opt.syntax = "on" -- better syntax by default
opt.colorcolumn = "80" -- column at 80 character
opt.wrap = true -- Enable line wrap
opt.cursorline = true -- Highlight current line
opt.smartindent = true
opt.spelllang = "en_us" -- Set spelling language
opt.spell = true -- Spelling is on by default (use <Leader>us to toggle)
