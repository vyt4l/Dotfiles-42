return {
  -- install + configure mellow
  {
    "mellow-theme/mellow.nvim",
    name = "mellow",
    lazy = false,
    priority = 1000, -- load before other start plugins
    config = function()
      -- Transparent background: must be set BEFORE loading the colorscheme.
      vim.g.mellow_transparent = true

      -- Highlight overrides so every plugin UI blends with the transparent
      -- background (editor core, popups, menus, floats, status/tab lines,
      -- LSP/diagnostics, diff, etc.).
      vim.g.mellow_highlight_overrides = {
        -- editor core
        Normal = { bg = "none" },
        NormalNC = { bg = "none" },
        SignColumn = { bg = "none" },
        LineNr = { bg = "none" },
        CursorLineNr = { bg = "none" },
        EndOfBuffer = { bg = "none" },
        VertSplit = { bg = "none" },
        WinSeparator = { bg = "none" },
        -- status / tab lines
        StatusLine = { bg = "none" },
        StatusLineNC = { bg = "none" },
        TabLine = { bg = "none" },
        TabLineFill = { bg = "none" },
        TabLineSel = { bg = "none" },
        -- popups / menus
        Pmenu = { bg = "none" },
        PmenuSel = { bg = "none" },
        PmenuSbar = { bg = "none" },
        PmenuThumb = { bg = "none" },
        NormalFloat = { bg = "none" },
        FloatBorder = { bg = "none" },
        -- lsp / diagnostics
        DiagnosticError = { bg = "none" },
        DiagnosticWarn = { bg = "none" },
        DiagnosticInfo = { bg = "none" },
        DiagnosticHint = { bg = "none" },
        -- git signs / diff
        DiffAdd = { bg = "none" },
        DiffChange = { bg = "none" },
        DiffDelete = { bg = "none" },
        DiffText = { bg = "none" },
      }

      vim.cmd.colorscheme("mellow")
    end,
  },

  -- tell LazyVim to load mellow instead of its default (tokyonight)
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "mellow",
    },
  },
}
