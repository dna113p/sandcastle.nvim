-- lazy.nvim integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors

  return {
    LazyH1 = { fg = p.black, bg = p.lime, bold = true },
    LazyH2 = { fg = p.lime, bold = true },

    LazyButton = { fg = p.fg, bg = p.bg_menu },
    LazyButtonActive = { fg = p.black, bg = p.lime, bold = true },

    LazyComment = { fg = p.comment },
    LazyCommit = { fg = p.cyan },
    LazyCommitIssue = { fg = p.purple },
    LazyCommitScope = { fg = p.fg, italic = true },
    LazyCommitType = { fg = p.neon_green, bold = true },

    LazyDir = { fg = p.cyan },
    LazyUrl = { fg = p.soft_green, underline = true },

    LazyDimmed = { fg = p.comment },
    LazyProp = { fg = p.purple_light },
    LazyValue = { fg = p.cyan },

    LazyNoCond = { fg = p.error },
    LazyLocal = { fg = p.warning },

    LazyProgressDone = { fg = p.lime },
    LazyProgressTodo = { fg = p.comment },

    LazyReasonCmd = { fg = p.neon_green },
    LazyReasonEvent = { fg = p.warning },
    LazyReasonFt = { fg = p.cyan },
    LazyReasonImport = { fg = p.purple },
    LazyReasonKeys = { fg = p.lime },
    LazyReasonPlugin = { fg = p.purple_light },
    LazyReasonRequire = { fg = p.cyan },
    LazyReasonRuntime = { fg = p.fg_dark },
    LazyReasonSource = { fg = p.soft_green },
    LazyReasonStart = { fg = p.green },

    LazySpecial = { fg = p.lime },
    LazyTaskError = { fg = p.error },
    LazyTaskOutput = { fg = p.fg },
  }
end

return M
