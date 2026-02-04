-- Telescope integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    TelescopeNormal = { fg = p.fg, bg = p.bg_widget },
    TelescopeBorder = { fg = p.comment, bg = p.bg_widget },
    TelescopeTitle = { fg = p.lime, bold = true },

    TelescopePromptNormal = { fg = p.fg, bg = p.bg_menu },
    TelescopePromptBorder = { fg = p.comment, bg = p.bg_menu },
    TelescopePromptTitle = { fg = p.black, bg = p.lime, bold = true },
    TelescopePromptPrefix = { fg = p.lime },
    TelescopePromptCounter = { fg = p.comment },

    TelescopeResultsNormal = { fg = p.fg, bg = p.bg_widget },
    TelescopeResultsBorder = { fg = p.comment, bg = p.bg_widget },
    TelescopeResultsTitle = { fg = p.lime, bold = true },

    TelescopePreviewNormal = { fg = p.fg, bg = p.bg },
    TelescopePreviewBorder = { fg = p.comment, bg = p.bg },
    TelescopePreviewTitle = { fg = p.lime, bold = true },

    TelescopeSelection = { fg = p.lime, bg = p.bg_visual, bold = true },
    TelescopeSelectionCaret = { fg = p.lime },
    TelescopeMultiSelection = { fg = p.cyan, bg = p.bg_visual },
    TelescopeMultiIcon = { fg = p.cyan },

    TelescopeMatching = { fg = p.neon_green, bold = true },
    TelescopePreviewMatch = { link = "Search" },

    TelescopePreviewLine = { bg = p.bg_visual },
    TelescopePreviewLink = { fg = p.cyan },
  }
end

return M
