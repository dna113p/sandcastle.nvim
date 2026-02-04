-- indent-blankline integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    -- v3
    IblIndent = { fg = p.bg_visual },
    IblWhitespace = { fg = p.bg_visual },
    IblScope = { fg = p.comment },

    -- Scope colors (rainbow)
    IndentBlanklineIndent1 = { fg = p.bg_visual },
    IndentBlanklineIndent2 = { fg = p.bg_visual },
    IndentBlanklineIndent3 = { fg = p.bg_visual },
    IndentBlanklineIndent4 = { fg = p.bg_visual },
    IndentBlanklineIndent5 = { fg = p.bg_visual },
    IndentBlanklineIndent6 = { fg = p.bg_visual },

    -- v2 compatibility
    IndentBlanklineChar = { fg = p.bg_visual },
    IndentBlanklineSpaceChar = { fg = p.bg_visual },
    IndentBlanklineSpaceCharBlankline = { fg = p.bg_visual },
    IndentBlanklineContextChar = { fg = p.comment },
    IndentBlanklineContextStart = { sp = p.comment, underline = true },
    IndentBlanklineContextSpaceChar = { fg = p.comment },
  }
end

return M
