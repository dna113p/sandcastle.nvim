-- Traditional Vim syntax highlight groups

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local s = require("sandcastle.palette").semantic

  return {
    -- Comments
    Comment = { fg = p.comment, italic = true },

    -- Constants
    Constant = { fg = s.constant },
    String = { fg = s.string },
    Character = { fg = s.string },
    Number = { fg = s.constant },
    Boolean = { fg = s.constant },
    Float = { fg = s.constant },

    -- Identifiers
    Identifier = { fg = s.variable },
    Function = { fg = s.func },

    -- Statements
    Statement = { fg = s.keyword },
    Conditional = { fg = s.keyword },
    Repeat = { fg = s.keyword },
    Label = { fg = s.keyword },
    Operator = { fg = s.operator },
    Keyword = { fg = s.keyword },
    Exception = { fg = s.keyword },

    -- Preprocessor
    PreProc = { fg = s.keyword },
    Include = { fg = s.keyword },
    Define = { fg = s.keyword },
    Macro = { fg = s.func },
    PreCondit = { fg = s.keyword },

    -- Types
    Type = { fg = s.type },
    StorageClass = { fg = s.storage },
    Structure = { fg = s.keyword },
    Typedef = { fg = s.keyword },

    -- Special
    Special = { fg = s.constant },
    SpecialChar = { fg = s.escape },
    Tag = { fg = s.tag },
    Delimiter = { fg = s.punctuation },
    SpecialComment = { fg = p.comment, italic = true },
    Debug = { fg = p.warning },

    -- Underlined
    Underlined = { underline = true },

    -- Ignore
    Ignore = { fg = p.comment },

    -- Error
    Error = { fg = p.error },

    -- Todo
    Todo = { fg = p.black, bg = p.lime, bold = true },

    -- Diff (traditional syntax)
    diffAdded = { fg = p.green },
    diffRemoved = { fg = p.delete },
    diffChanged = { fg = p.modified },
    diffOldFile = { fg = p.warning },
    diffNewFile = { fg = p.green },
    diffFile = { fg = p.cyan },
    diffLine = { fg = p.comment },
    diffIndexLine = { fg = p.purple },

    -- Git commit
    gitcommitOverflow = { fg = p.error },
    gitcommitSummary = { fg = p.fg },
    gitcommitComment = { fg = p.comment },
    gitcommitUntracked = { fg = p.comment },
    gitcommitDiscarded = { fg = p.comment },
    gitcommitSelected = { fg = p.comment },
    gitcommitHeader = { fg = p.purple },
    gitcommitSelectedType = { fg = p.cyan },
    gitcommitUnmergedType = { fg = p.cyan },
    gitcommitDiscardedType = { fg = p.cyan },
    gitcommitBranch = { fg = p.lime, bold = true },
    gitcommitUntrackedFile = { fg = p.cyan },
    gitcommitUnmergedFile = { fg = p.error, bold = true },
    gitcommitDiscardedFile = { fg = p.delete },
    gitcommitSelectedFile = { fg = p.green },

    -- Help
    helpCommand = { fg = p.cyan },
    helpExample = { fg = p.neon_green },
    helpHeader = { fg = p.lime, bold = true },
    helpSectionDelim = { fg = p.comment },
  }
end

return M
