-- nvim-notify integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    NotifyBackground = { bg = p.bg_widget },

    NotifyERRORBorder = { fg = p.error },
    NotifyERRORIcon = { fg = p.error },
    NotifyERRORTitle = { fg = p.error, bold = true },
    NotifyERRORBody = { fg = p.fg },

    NotifyWARNBorder = { fg = p.warning },
    NotifyWARNIcon = { fg = p.warning },
    NotifyWARNTitle = { fg = p.warning, bold = true },
    NotifyWARNBody = { fg = p.fg },

    NotifyINFOBorder = { fg = p.cyan },
    NotifyINFOIcon = { fg = p.cyan },
    NotifyINFOTitle = { fg = p.cyan, bold = true },
    NotifyINFOBody = { fg = p.fg },

    NotifyDEBUGBorder = { fg = p.comment },
    NotifyDEBUGIcon = { fg = p.comment },
    NotifyDEBUGTitle = { fg = p.comment, bold = true },
    NotifyDEBUGBody = { fg = p.fg },

    NotifyTRACEBorder = { fg = p.purple },
    NotifyTRACEIcon = { fg = p.purple },
    NotifyTRACETitle = { fg = p.purple, bold = true },
    NotifyTRACEBody = { fg = p.fg },

    NotifyLogTime = { fg = p.comment },
    NotifyLogTitle = { fg = p.lime },
  }
end

return M
