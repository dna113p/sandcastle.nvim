-- Gitsigns integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    GitSignsAdd = { fg = p.green },
    GitSignsChange = { fg = p.modified },
    GitSignsDelete = { fg = p.delete },
    GitSignsChangedelete = { fg = p.modified },
    GitSignsTopdelete = { fg = p.delete },
    GitSignsUntracked = { fg = p.green },

    GitSignsAddNr = { fg = p.green },
    GitSignsChangeNr = { fg = p.modified },
    GitSignsDeleteNr = { fg = p.delete },

    GitSignsAddLn = { bg = util.blend(p.green, p.bg, 0.1) },
    GitSignsChangeLn = { bg = util.blend(p.modified, p.bg, 0.1) },
    GitSignsDeleteLn = { bg = util.blend(p.delete, p.bg, 0.1) },

    GitSignsAddInline = { bg = util.blend(p.green, p.bg, 0.2) },
    GitSignsChangeInline = { bg = util.blend(p.modified, p.bg, 0.2) },
    GitSignsDeleteInline = { bg = util.blend(p.delete, p.bg, 0.2) },

    GitSignsAddPreview = { fg = p.green },
    GitSignsDeletePreview = { fg = p.delete },

    GitSignsCurrentLineBlame = { fg = p.comment, italic = true },
    GitSignsAddLnInline = { bg = util.blend(p.green, p.bg, 0.3) },
    GitSignsChangeLnInline = { bg = util.blend(p.modified, p.bg, 0.3) },
    GitSignsDeleteLnInline = { bg = util.blend(p.delete, p.bg, 0.3) },

    GitSignsDeleteVirtLn = { fg = p.delete },
    GitSignsDeleteVirtLnInline = { bg = util.blend(p.delete, p.bg, 0.2) },
  }
end

return M
