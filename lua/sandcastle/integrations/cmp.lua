-- nvim-cmp integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    CmpItemAbbr = { fg = p.fg },
    CmpItemAbbrDeprecated = { fg = p.comment, strikethrough = true },
    CmpItemAbbrMatch = { fg = p.neon_green, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = p.neon_green, bold = true },
    CmpItemMenu = { fg = p.comment },

    CmpItemKindDefault = { fg = p.fg_dark },

    -- Kind icons
    CmpItemKindText = { fg = p.fg },
    CmpItemKindMethod = { fg = p.neon_green },
    CmpItemKindFunction = { fg = p.neon_green },
    CmpItemKindConstructor = { fg = p.purple_light },
    CmpItemKindField = { fg = p.white },
    CmpItemKindVariable = { fg = p.white },
    CmpItemKindClass = { fg = p.purple_light },
    CmpItemKindInterface = { fg = p.cyan },
    CmpItemKindModule = { fg = p.cyan },
    CmpItemKindProperty = { fg = p.white },
    CmpItemKindUnit = { fg = p.purple_light },
    CmpItemKindValue = { fg = p.cyan },
    CmpItemKindEnum = { fg = p.purple_light },
    CmpItemKindKeyword = { fg = p.purple },
    CmpItemKindSnippet = { fg = p.soft_green },
    CmpItemKindColor = { fg = p.lime },
    CmpItemKindFile = { fg = p.cyan },
    CmpItemKindReference = { fg = p.purple },
    CmpItemKindFolder = { fg = p.cyan },
    CmpItemKindEnumMember = { fg = p.cyan },
    CmpItemKindConstant = { fg = p.cyan },
    CmpItemKindStruct = { fg = p.purple_light },
    CmpItemKindEvent = { fg = p.purple_light },
    CmpItemKindOperator = { fg = p.mint },
    CmpItemKindTypeParameter = { fg = p.purple_light },
    CmpItemKindCopilot = { fg = p.green },

    -- Ghost text
    CmpGhostText = { fg = p.comment, italic = true },
  }
end

return M
