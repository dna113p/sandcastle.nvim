-- nvim-tree integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    NvimTreeNormal = { fg = p.fg, bg = p.black },
    NvimTreeNormalNC = { fg = p.fg, bg = p.black },
    NvimTreeWinSeparator = { fg = p.black, bg = p.black },
    NvimTreeEndOfBuffer = { fg = p.black },

    NvimTreeFolderName = { fg = p.cyan },
    NvimTreeFolderIcon = { fg = p.cyan },
    NvimTreeOpenedFolderName = { fg = p.cyan, bold = true },
    NvimTreeEmptyFolderName = { fg = p.comment },
    NvimTreeSymlinkFolderName = { fg = p.cyan, italic = true },

    NvimTreeRootFolder = { fg = p.lime, bold = true },
    NvimTreeIndentMarker = { fg = p.bg_visual },

    NvimTreeFileIcon = { fg = p.fg_dark },
    NvimTreeSpecialFile = { fg = p.lime },
    NvimTreeImageFile = { fg = p.purple },
    NvimTreeSymlink = { fg = p.cyan, italic = true },
    NvimTreeExecFile = { fg = p.neon_green },

    NvimTreeGitDirty = { fg = p.modified },
    NvimTreeGitStaged = { fg = p.green },
    NvimTreeGitMerge = { fg = p.conflict },
    NvimTreeGitRenamed = { fg = p.modified },
    NvimTreeGitNew = { fg = p.green },
    NvimTreeGitDeleted = { fg = p.delete },
    NvimTreeGitIgnored = { fg = p.ignored },

    NvimTreeOpenedFile = { fg = p.lime },
    NvimTreeModifiedFile = { fg = p.modified },
    NvimTreeCursorLine = { bg = p.bg_visual },

    NvimTreeBookmark = { fg = p.purple },
    NvimTreeBookmarkIcon = { fg = p.purple },

    NvimTreeWindowPicker = { fg = p.black, bg = p.lime, bold = true },

    NvimTreeCopiedHL = { fg = p.cyan },
    NvimTreeCutHL = { fg = p.delete },
  }
end

return M
