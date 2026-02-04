-- mini.nvim integration

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local util = require("sandcastle.util")

  return {
    -- mini.completion
    MiniCompletionActiveParameter = { underline = true },

    -- mini.cursorword
    MiniCursorword = { bg = p.bg_visual },
    MiniCursorwordCurrent = { bg = p.bg_visual },

    -- mini.diff
    MiniDiffSignAdd = { fg = p.green },
    MiniDiffSignChange = { fg = p.modified },
    MiniDiffSignDelete = { fg = p.delete },
    MiniDiffOverAdd = { bg = util.blend(p.green, p.bg, 0.15) },
    MiniDiffOverChange = { bg = util.blend(p.modified, p.bg, 0.15) },
    MiniDiffOverContext = { bg = p.bg_visual },
    MiniDiffOverDelete = { bg = util.blend(p.delete, p.bg, 0.15) },

    -- mini.files
    MiniFilesNormal = { fg = p.fg, bg = p.bg_widget },
    MiniFilesBorder = { fg = p.comment, bg = p.bg_widget },
    MiniFilesBorderModified = { fg = p.modified, bg = p.bg_widget },
    MiniFilesCursorLine = { bg = p.bg_visual },
    MiniFilesDirectory = { fg = p.cyan },
    MiniFilesFile = { fg = p.fg },
    MiniFilesTitle = { fg = p.lime, bold = true },
    MiniFilesTitleFocused = { fg = p.black, bg = p.lime, bold = true },

    -- mini.hipatterns
    MiniHipatternsFixme = { fg = p.black, bg = p.error, bold = true },
    MiniHipatternsHack = { fg = p.black, bg = p.warning, bold = true },
    MiniHipatternsNote = { fg = p.black, bg = p.cyan, bold = true },
    MiniHipatternsTodo = { fg = p.black, bg = p.lime, bold = true },

    -- mini.indentscope
    MiniIndentscopeSymbol = { fg = p.comment },
    MiniIndentscopeSymbolOff = { fg = p.bg_visual },

    -- mini.jump
    MiniJump = { fg = p.black, bg = p.lime },
    MiniJump2dSpot = { fg = p.lime, bold = true },
    MiniJump2dSpotAhead = { fg = p.cyan },
    MiniJump2dSpotUnique = { fg = p.purple },

    -- mini.map
    MiniMapNormal = { fg = p.comment },
    MiniMapSymbolCount = { fg = p.purple },
    MiniMapSymbolLine = { fg = p.lime },
    MiniMapSymbolView = { fg = p.cyan },

    -- mini.notify
    MiniNotifyBorder = { fg = p.comment },
    MiniNotifyNormal = { fg = p.fg, bg = p.bg_widget },
    MiniNotifyTitle = { fg = p.lime, bold = true },

    -- mini.operators
    MiniOperatorsExchangeFrom = { bg = p.bg_visual },

    -- mini.pick
    MiniPickBorder = { fg = p.comment, bg = p.bg_widget },
    MiniPickBorderBusy = { fg = p.warning },
    MiniPickBorderText = { fg = p.lime, bold = true },
    MiniPickIconDirectory = { fg = p.cyan },
    MiniPickIconFile = { fg = p.fg_dark },
    MiniPickHeader = { fg = p.purple },
    MiniPickMatchCurrent = { bg = p.bg_visual },
    MiniPickMatchMarked = { bg = p.bg_menu },
    MiniPickMatchRanges = { fg = p.neon_green, bold = true },
    MiniPickNormal = { fg = p.fg, bg = p.bg_widget },
    MiniPickPreviewLine = { bg = p.bg_visual },
    MiniPickPreviewRegion = { link = "IncSearch" },
    MiniPickPrompt = { fg = p.lime },

    -- mini.starter
    MiniStarterCurrent = { bold = true },
    MiniStarterFooter = { fg = p.comment, italic = true },
    MiniStarterHeader = { fg = p.lime },
    MiniStarterInactive = { fg = p.comment },
    MiniStarterItem = { fg = p.fg },
    MiniStarterItemBullet = { fg = p.lime },
    MiniStarterItemPrefix = { fg = p.purple },
    MiniStarterQuery = { fg = p.neon_green, bold = true },
    MiniStarterSection = { fg = p.purple, bold = true },

    -- mini.statusline
    MiniStatuslineDevinfo = { fg = p.fg, bg = p.bg_menu },
    MiniStatuslineFileinfo = { fg = p.fg, bg = p.bg_menu },
    MiniStatuslineFilename = { fg = p.comment, bg = p.bg_widget },
    MiniStatuslineInactive = { fg = p.comment, bg = p.black },
    MiniStatuslineModeCommand = { fg = p.black, bg = p.warning, bold = true },
    MiniStatuslineModeInsert = { fg = p.black, bg = p.green, bold = true },
    MiniStatuslineModeNormal = { fg = p.black, bg = p.lime, bold = true },
    MiniStatuslineModeOther = { fg = p.black, bg = p.cyan, bold = true },
    MiniStatuslineModeReplace = { fg = p.black, bg = p.delete, bold = true },
    MiniStatuslineModeVisual = { fg = p.black, bg = p.purple, bold = true },

    -- mini.surround
    MiniSurround = { fg = p.black, bg = p.lime },

    -- mini.tabline
    MiniTablineCurrent = { fg = p.fg, bg = p.bg, bold = true },
    MiniTablineFill = { bg = p.black },
    MiniTablineHidden = { fg = p.comment, bg = p.black },
    MiniTablineModifiedCurrent = { fg = p.modified, bg = p.bg, bold = true },
    MiniTablineModifiedHidden = { fg = p.modified, bg = p.black },
    MiniTablineModifiedVisible = { fg = p.modified, bg = p.black },
    MiniTablineTabpagesection = { fg = p.black, bg = p.lime, bold = true },
    MiniTablineVisible = { fg = p.fg_dim, bg = p.black },

    -- mini.test
    MiniTestEmphasis = { bold = true },
    MiniTestFail = { fg = p.error, bold = true },
    MiniTestPass = { fg = p.green, bold = true },

    -- mini.trailspace
    MiniTrailspace = { bg = p.error },
  }
end

return M
