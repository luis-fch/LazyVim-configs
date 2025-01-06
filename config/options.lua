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

-- Set the color of the column after loading the color scheme
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    -- Colors used for the indent guidelines
    vim.api.nvim_set_hl(0, "darkGrayIndent", { fg = "#373737" })
    vim.api.nvim_set_hl(0, "grayIndent", { fg = "#545454" })
    -- Color for the ColorColumn
    vim.cmd([[ highlight ColorColumn ctermbg=NONE guibg=#373737 ]])
    -- Change diagnostic colors to match Material Darker
    vim.cmd([[ hi DiagnosticError ctermfg=9 guifg=#ff5370 ]])
    vim.cmd([[ hi DiagnosticWarn ctermfg=11 guifg=#ffcb6b ]])
    vim.cmd([[ hi DiagnosticHint ctermfg=12 guifg=#89ddff ]])
  end,
})
