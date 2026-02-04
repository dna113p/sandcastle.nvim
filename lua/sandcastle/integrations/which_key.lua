-- which-key integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    WhichKey = { fg = p.lime },
    WhichKeyGroup = { fg = p.purple },
    WhichKeySeparator = { fg = p.comment },
    WhichKeyDesc = { fg = p.fg },
    WhichKeyValue = { fg = p.cyan },
    WhichKeyFloat = { bg = p.bg_widget },
    WhichKeyBorder = { fg = p.comment, bg = p.bg_widget },
  }
end

return M
