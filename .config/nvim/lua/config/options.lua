-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
local opt = vim.opt

opt.expandtab = false -- Use hard tabs instead of spaces
opt.tabstop = 4 -- A TAB character looks like 4 spaces wide
opt.shiftwidth = 4 -- Number of spaces inserted when indenting
opt.softtabstop = 4 -- Number of spaces a tab counts for when editing

-- Transparent UI: floating windows and popup menus blend with the
-- transparent colorscheme background.
opt.winblend = 10 -- transparency for floating windows
opt.pumblend = 10 -- transparency for popup menus (completion, etc.)
