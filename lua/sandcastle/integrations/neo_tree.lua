-- Neo-tree integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    NeoTreeNormal = { fg = p.fg, bg = p.black },
    NeoTreeNormalNC = { fg = p.fg, bg = p.black },
    NeoTreeEndOfBuffer = { fg = p.black },
    NeoTreeWinSeparator = { fg = p.black, bg = p.black },

    NeoTreeDirectoryName = { fg = p.cyan },
    NeoTreeDirectoryIcon = { fg = p.cyan },
    NeoTreeRootName = { fg = p.lime, bold = true },
    NeoTreeFileName = { fg = p.fg },
    NeoTreeFileIcon = { fg = p.fg_dark },
    NeoTreeSymbolicLinkTarget = { fg = p.cyan, italic = true },

    NeoTreeIndentMarker = { fg = p.bg_visual },
    NeoTreeExpander = { fg = p.comment },

    NeoTreeCursorLine = { bg = p.bg_visual },
    NeoTreeTitleBar = { fg = p.black, bg = p.lime, bold = true },
    NeoTreeFloatBorder = { fg = p.comment },
    NeoTreeFloatTitle = { fg = p.lime, bold = true },

    NeoTreeGitAdded = { fg = p.green },
    NeoTreeGitConflict = { fg = p.conflict },
    NeoTreeGitDeleted = { fg = p.delete },
    NeoTreeGitIgnored = { fg = p.ignored },
    NeoTreeGitModified = { fg = p.modified },
    NeoTreeGitUnstaged = { fg = p.modified },
    NeoTreeGitUntracked = { fg = p.green },
    NeoTreeGitStaged = { fg = p.green },

    NeoTreeModified = { fg = p.modified },
    NeoTreeDimText = { fg = p.comment },
    NeoTreeFilterTerm = { fg = p.neon_green, bold = true },
    NeoTreeTabActive = { fg = p.fg, bg = p.bg, bold = true },
    NeoTreeTabInactive = { fg = p.comment, bg = p.black },
    NeoTreeTabSeparatorActive = { fg = p.bg, bg = p.bg },
    NeoTreeTabSeparatorInactive = { fg = p.black, bg = p.black },

    NeoTreeDotfile = { fg = p.comment },
    NeoTreeHiddenByName = { fg = p.comment },
  }
end

return M
