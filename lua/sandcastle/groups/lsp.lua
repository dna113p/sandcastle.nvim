-- LSP and diagnostic highlight groups

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local s = require("sandcastle.palette").semantic
  local util = require("sandcastle.util")

  return {
    -- Diagnostics
    DiagnosticError = { fg = s.diag_error },
    DiagnosticWarn = { fg = s.diag_warn },
    DiagnosticInfo = { fg = s.diag_info },
    DiagnosticHint = { fg = s.diag_hint },
    DiagnosticOk = { fg = p.green },

    -- Virtual text
    DiagnosticVirtualTextError = { fg = s.diag_error, bg = util.blend(s.diag_error, p.bg, 0.1) },
    DiagnosticVirtualTextWarn = { fg = s.diag_warn, bg = util.blend(s.diag_warn, p.bg, 0.1) },
    DiagnosticVirtualTextInfo = { fg = s.diag_info, bg = util.blend(s.diag_info, p.bg, 0.1) },
    DiagnosticVirtualTextHint = { fg = s.diag_hint, bg = util.blend(s.diag_hint, p.bg, 0.1) },
    DiagnosticVirtualTextOk = { fg = p.green, bg = util.blend(p.green, p.bg, 0.1) },

    -- Underlines
    DiagnosticUnderlineError = { undercurl = true, sp = s.diag_error },
    DiagnosticUnderlineWarn = { undercurl = true, sp = s.diag_warn },
    DiagnosticUnderlineInfo = { undercurl = true, sp = s.diag_info },
    DiagnosticUnderlineHint = { undercurl = true, sp = s.diag_hint },
    DiagnosticUnderlineOk = { undercurl = true, sp = p.green },

    -- Floating windows
    DiagnosticFloatingError = { fg = s.diag_error },
    DiagnosticFloatingWarn = { fg = s.diag_warn },
    DiagnosticFloatingInfo = { fg = s.diag_info },
    DiagnosticFloatingHint = { fg = s.diag_hint },
    DiagnosticFloatingOk = { fg = p.green },

    -- Sign column
    DiagnosticSignError = { fg = s.diag_error },
    DiagnosticSignWarn = { fg = s.diag_warn },
    DiagnosticSignInfo = { fg = s.diag_info },
    DiagnosticSignHint = { fg = s.diag_hint },
    DiagnosticSignOk = { fg = p.green },

    -- Deprecated & unnecessary
    DiagnosticDeprecated = { strikethrough = true, fg = p.comment },
    DiagnosticUnnecessary = { fg = p.comment },

    -- LSP References
    LspReferenceText = { bg = util.blend(p.purple, p.bg, 0.15) },
    LspReferenceRead = { bg = util.blend(p.green, p.bg, 0.15) },
    LspReferenceWrite = { bg = util.blend(p.warning, p.bg, 0.15) },

    -- LSP Signature
    LspSignatureActiveParameter = { fg = p.lime, bold = true },

    -- LSP CodeLens
    LspCodeLens = { fg = p.comment },
    LspCodeLensSeparator = { fg = p.comment },

    -- Inlay hints
    LspInlayHint = { fg = p.comment, bg = util.blend(p.comment, p.bg, 0.1), italic = true },

    -- Semantic tokens (LSP)
    ["@lsp.type.class"] = { fg = s.type },
    ["@lsp.type.comment"] = { link = "@comment" },
    ["@lsp.type.decorator"] = { fg = s.attribute },
    ["@lsp.type.enum"] = { fg = s.type },
    ["@lsp.type.enumMember"] = { fg = s.constant },
    ["@lsp.type.event"] = { fg = s.type },
    ["@lsp.type.function"] = { fg = s.func },
    ["@lsp.type.interface"] = { fg = s.interface },
    ["@lsp.type.keyword"] = { fg = s.keyword },
    ["@lsp.type.macro"] = { fg = s.func },
    ["@lsp.type.method"] = { fg = s.func },
    ["@lsp.type.modifier"] = { fg = s.modifier },
    ["@lsp.type.namespace"] = { fg = s.constant, italic = true },
    ["@lsp.type.number"] = { fg = s.constant },
    ["@lsp.type.operator"] = { fg = s.operator },
    ["@lsp.type.parameter"] = { fg = s.parameter },
    ["@lsp.type.property"] = { fg = s.property },
    ["@lsp.type.regexp"] = { fg = s.escape },
    ["@lsp.type.string"] = { fg = s.string },
    ["@lsp.type.struct"] = { fg = s.type },
    ["@lsp.type.type"] = { fg = s.type },
    ["@lsp.type.typeParameter"] = { fg = s.type },
    ["@lsp.type.variable"] = { fg = s.variable },

    -- Modifiers
    ["@lsp.mod.defaultLibrary"] = { fg = s.builtin },
    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.mod.readonly"] = {},
    ["@lsp.mod.async"] = {},

    -- Type + modifier combinations
    ["@lsp.typemod.function.defaultLibrary"] = { fg = s.builtin },
    ["@lsp.typemod.method.defaultLibrary"] = { fg = s.builtin },
    ["@lsp.typemod.variable.defaultLibrary"] = { fg = s.builtin, italic = true },
    ["@lsp.typemod.variable.readonly"] = { fg = s.constant },
    ["@lsp.typemod.property.readonly"] = { fg = s.constant },
    ["@lsp.typemod.parameter.readonly"] = {},
  }
end

return M
