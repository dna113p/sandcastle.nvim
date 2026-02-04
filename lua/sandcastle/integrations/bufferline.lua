-- Bufferline integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    BufferLineFill = { bg = p.black },
    BufferLineBackground = { fg = p.fg_dark, bg = p.black },

    BufferLineBuffer = { fg = p.fg_dark, bg = p.black },
    BufferLineBufferSelected = { fg = p.fg, bg = p.bg, bold = true },
    BufferLineBufferVisible = { fg = p.fg_dim, bg = p.black },

    BufferLineTab = { fg = p.fg_dark, bg = p.black },
    BufferLineTabSelected = { fg = p.lime, bg = p.bg, bold = true },
    BufferLineTabClose = { fg = p.delete, bg = p.black },

    BufferLineCloseButton = { fg = p.fg_dark, bg = p.black },
    BufferLineCloseButtonSelected = { fg = p.delete, bg = p.bg },
    BufferLineCloseButtonVisible = { fg = p.fg_dark, bg = p.black },

    BufferLineModified = { fg = p.modified, bg = p.black },
    BufferLineModifiedSelected = { fg = p.modified, bg = p.bg },
    BufferLineModifiedVisible = { fg = p.modified, bg = p.black },

    BufferLineDuplicate = { fg = p.comment, bg = p.black, italic = true },
    BufferLineDuplicateSelected = { fg = p.fg_dim, bg = p.bg, italic = true },
    BufferLineDuplicateVisible = { fg = p.comment, bg = p.black, italic = true },

    BufferLineSeparator = { fg = p.black, bg = p.black },
    BufferLineSeparatorSelected = { fg = p.black, bg = p.bg },
    BufferLineSeparatorVisible = { fg = p.black, bg = p.black },

    BufferLineIndicatorSelected = { fg = p.lime, bg = p.bg },
    BufferLineIndicatorVisible = { fg = p.comment, bg = p.black },

    BufferLinePick = { fg = p.lime, bg = p.black, bold = true },
    BufferLinePickSelected = { fg = p.lime, bg = p.bg, bold = true },
    BufferLinePickVisible = { fg = p.lime, bg = p.black, bold = true },

    BufferLineOffsetSeparator = { fg = p.bg_widget, bg = p.black },
    BufferLineTruncMarker = { fg = p.comment, bg = p.black },

    BufferLineError = { fg = p.error, bg = p.black },
    BufferLineErrorDiagnostic = { fg = p.error, bg = p.black },
    BufferLineWarning = { fg = p.warning, bg = p.black },
    BufferLineWarningDiagnostic = { fg = p.warning, bg = p.black },
    BufferLineInfo = { fg = p.cyan, bg = p.black },
    BufferLineInfoDiagnostic = { fg = p.cyan, bg = p.black },
    BufferLineHint = { fg = p.mint, bg = p.black },
    BufferLineHintDiagnostic = { fg = p.mint, bg = p.black },

    BufferLineNumbers = { fg = p.comment, bg = p.black },
    BufferLineNumbersSelected = { fg = p.fg, bg = p.bg },
    BufferLineNumbersVisible = { fg = p.comment, bg = p.black },
  }
end

return M
