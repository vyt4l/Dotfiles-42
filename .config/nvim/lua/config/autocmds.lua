-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Keep every plugin UI transparent with the colorscheme background.
-- Re-applies after the colorscheme (re)loads so transparency survives
-- reloads and covers plugin highlight groups the theme may not touch.
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("user_transparent", { clear = true }),
  pattern = "*",
  callback = function()
    local transparent = { bg = "NONE" }
    for _, group in ipairs({
      -- editor core
      "Normal",
      "NormalNC",
      "SignColumn",
      "LineNr",
      "CursorLineNr",
      "EndOfBuffer",
      "VertSplit",
      "WinSeparator",
      -- status / tab lines
      "StatusLine",
      "StatusLineNC",
      "TabLine",
      "TabLineFill",
      "TabLineSel",
      -- popups / menus
      "Pmenu",
      "PmenuSel",
      "PmenuSbar",
      "PmenuThumb",
      "NormalFloat",
      "FloatBorder",
      -- lsp / diagnostics
      "DiagnosticError",
      "DiagnosticWarn",
      "DiagnosticInfo",
      "DiagnosticHint",
      -- git signs / diff
      "DiffAdd",
      "DiffChange",
      "DiffDelete",
      "DiffText",
    }) do
      vim.api.nvim_set_hl(0, group, transparent)
    end
  end,
})
