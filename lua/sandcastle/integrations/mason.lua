-- mason.nvim integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    MasonNormal = { fg = p.fg, bg = p.bg_widget },

    MasonHeader = { fg = p.black, bg = p.lime, bold = true },
    MasonHeaderSecondary = { fg = p.black, bg = p.cyan, bold = true },

    MasonHeading = { fg = p.fg, bold = true },

    MasonHighlight = { fg = p.lime },
    MasonHighlightBlock = { fg = p.black, bg = p.lime },
    MasonHighlightBlockBold = { fg = p.black, bg = p.lime, bold = true },

    MasonHighlightSecondary = { fg = p.cyan },
    MasonHighlightBlockSecondary = { fg = p.black, bg = p.cyan },
    MasonHighlightBlockBoldSecondary = { fg = p.black, bg = p.cyan, bold = true },

    MasonMuted = { fg = p.comment },
    MasonMutedBlock = { fg = p.fg, bg = p.bg_menu },
    MasonMutedBlockBold = { fg = p.fg, bg = p.bg_menu, bold = true },

    MasonError = { fg = p.error },
    MasonWarning = { fg = p.warning },

    MasonLink = { fg = p.soft_green, underline = true },
  }
end

return M
