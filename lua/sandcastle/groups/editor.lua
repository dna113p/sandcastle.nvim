-- Editor highlight groups (core Neovim UI)

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local s = require("sandcastle.palette").semantic
  local opts = require("sandcastle").options
  local util = require("sandcastle.util")

  local transparent = opts.transparent_background

  return {
    -- Basic UI
    Normal = { fg = p.fg, bg = transparent and p.none or p.bg },
    NormalNC = { fg = p.fg, bg = transparent and p.none or p.bg },
    NormalFloat = { fg = p.fg, bg = p.bg_widget },
    FloatBorder = { fg = p.comment, bg = p.bg_widget },
    FloatTitle = { fg = p.lime, bg = p.bg_widget, bold = true },

    -- Cursor
    Cursor = { fg = p.bg, bg = p.fg },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    CursorLine = { bg = util.blend(p.bg_widget, p.bg, 0.5) },
    CursorColumn = { link = "CursorLine" },
    TermCursor = { fg = p.bg, bg = p.lime },
    TermCursorNC = { fg = p.bg, bg = p.comment },

    -- Line numbers
    LineNr = { fg = p.line_nr },
    LineNrAbove = { fg = p.line_nr },
    LineNrBelow = { fg = p.line_nr },
    CursorLineNr = { fg = p.fg_dim, bold = true },
    CursorLineFold = { link = "CursorLineNr" },
    CursorLineSign = { link = "CursorLine" },

    -- Sign column
    SignColumn = { fg = p.comment, bg = transparent and p.none or p.bg },
    FoldColumn = { fg = p.comment, bg = transparent and p.none or p.bg },
    Folded = { fg = p.comment, bg = p.bg_widget },

    -- Search & selection
    Search = { fg = p.black, bg = p.lime },
    IncSearch = { fg = p.black, bg = p.lime_bright },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = p.black, bg = p.warning },
    Visual = { bg = p.bg_visual },
    VisualNOS = { link = "Visual" },

    -- Matching
    MatchParen = { fg = p.lime, bold = true, underline = true },

    -- Splits & windows
    VertSplit = { fg = p.bg_widget },
    WinSeparator = { fg = p.bg_widget },
    WinBar = { fg = p.fg, bg = transparent and p.none or p.bg },
    WinBarNC = { fg = p.comment, bg = transparent and p.none or p.bg },

    -- Status line
    StatusLine = { fg = p.fg_darker, bg = p.black },
    StatusLineNC = { fg = p.comment, bg = p.black },
    StatusLineTerm = { link = "StatusLine" },
    StatusLineTermNC = { link = "StatusLineNC" },

    -- Tab line
    TabLine = { fg = p.fg_dark, bg = p.black },
    TabLineFill = { bg = p.black },
    TabLineSel = { fg = p.fg, bg = p.bg },

    -- Command line & messages
    MsgArea = { fg = p.fg },
    MsgSeparator = { fg = p.comment },
    MoreMsg = { fg = p.mint },
    ModeMsg = { fg = p.fg, bold = true },
    Question = { fg = p.cyan },
    ErrorMsg = { fg = p.error, bold = true },
    WarningMsg = { fg = p.warning, bold = true },

    -- Popup menu (completion, etc.)
    Pmenu = { fg = p.fg, bg = p.bg_widget },
    PmenuSel = { fg = p.black, bg = p.lime },
    PmenuSbar = { bg = p.bg_menu },
    PmenuThumb = { bg = p.comment },
    PmenuKind = { fg = p.purple },
    PmenuKindSel = { fg = p.black, bg = p.lime },
    PmenuExtra = { fg = p.comment },
    PmenuExtraSel = { fg = p.black, bg = p.lime },

    -- Columns
    ColorColumn = { bg = p.bg_widget },
    CursorLineNr = { fg = p.fg_dim, bold = true },
    
    -- Diff
    DiffAdd = { fg = p.green, bg = util.blend(p.green, p.bg, 0.15) },
    DiffChange = { fg = p.modified, bg = util.blend(p.modified, p.bg, 0.15) },
    DiffDelete = { fg = p.delete, bg = util.blend(p.delete, p.bg, 0.15) },
    DiffText = { fg = p.fg, bg = util.blend(p.modified, p.bg, 0.3) },

    -- Spell
    SpellBad = { undercurl = true, sp = p.error },
    SpellCap = { undercurl = true, sp = p.warning },
    SpellLocal = { undercurl = true, sp = p.cyan },
    SpellRare = { undercurl = true, sp = p.purple },

    -- Misc
    Directory = { fg = p.cyan },
    EndOfBuffer = { fg = transparent and p.comment or p.bg },
    NonText = { fg = p.comment },
    SpecialKey = { fg = p.comment },
    Whitespace = { fg = p.bg_visual },
    Conceal = { fg = p.comment },
    Title = { fg = p.lime, bold = true },
    QuickFixLine = { bg = p.bg_visual },
    healthSuccess = { fg = p.green },
    healthWarning = { fg = p.warning },
    healthError = { fg = p.error },

    -- Neovim specific
    NvimInternalError = { fg = p.white, bg = p.error },
    RedrawDebugClear = { fg = p.black, bg = p.warning },
    RedrawDebugComposed = { fg = p.black, bg = p.green },
    RedrawDebugRecompose = { fg = p.black, bg = p.error },
  }
end

return M
