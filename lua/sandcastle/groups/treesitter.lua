-- Tree-sitter highlight groups

local M = {}

function M.get()
  local p = require("sandcastle.palette").colors
  local s = require("sandcastle.palette").semantic

  return {
    -- Identifiers
    ["@variable"] = { fg = s.variable },
    ["@variable.builtin"] = { fg = s.builtin, italic = true },
    ["@variable.parameter"] = { fg = s.parameter },
    ["@variable.parameter.builtin"] = { fg = s.builtin, italic = true },
    ["@variable.member"] = { fg = s.property },

    -- Constants
    ["@constant"] = { fg = s.constant },
    ["@constant.builtin"] = { fg = s.constant },
    ["@constant.macro"] = { fg = s.constant },

    -- Modules
    ["@module"] = { fg = s.constant, italic = true },
    ["@module.builtin"] = { fg = s.builtin, italic = true },

    -- Strings
    ["@string"] = { fg = s.string },
    ["@string.documentation"] = { fg = s.string },
    ["@string.regexp"] = { fg = s.escape },
    ["@string.escape"] = { fg = s.escape },
    ["@string.special"] = { fg = s.escape },
    ["@string.special.symbol"] = { fg = s.constant },
    ["@string.special.path"] = { fg = s.string },
    ["@string.special.url"] = { fg = s.link, underline = true },

    -- Characters
    ["@character"] = { fg = s.string },
    ["@character.special"] = { fg = s.escape },

    -- Numbers & Booleans
    ["@number"] = { fg = s.constant },
    ["@number.float"] = { fg = s.constant },
    ["@boolean"] = { fg = s.constant },

    -- Types
    ["@type"] = { fg = s.type },
    ["@type.builtin"] = { fg = s.builtin },
    ["@type.definition"] = { fg = s.type },
    ["@type.qualifier"] = { fg = s.keyword },

    -- Attributes
    ["@attribute"] = { fg = s.attribute },
    ["@attribute.builtin"] = { fg = s.builtin },
    ["@property"] = { fg = s.property },

    -- Functions
    ["@function"] = { fg = s.func },
    ["@function.builtin"] = { fg = s.builtin },
    ["@function.call"] = { fg = s.func_call },
    ["@function.macro"] = { fg = s.func },
    ["@function.method"] = { fg = s.func },
    ["@function.method.call"] = { fg = s.func_call },

    -- Constructors
    ["@constructor"] = { fg = s.type },

    -- Operators
    ["@operator"] = { fg = s.operator },

    -- Keywords
    ["@keyword"] = { fg = s.keyword },
    ["@keyword.coroutine"] = { fg = s.keyword },
    ["@keyword.function"] = { fg = s.keyword },
    ["@keyword.operator"] = { fg = s.operator },
    ["@keyword.import"] = { fg = s.keyword },
    ["@keyword.type"] = { fg = s.keyword },
    ["@keyword.modifier"] = { fg = s.modifier },
    ["@keyword.repeat"] = { fg = s.keyword },
    ["@keyword.return"] = { fg = s.keyword },
    ["@keyword.debug"] = { fg = p.warning },
    ["@keyword.exception"] = { fg = s.keyword },
    ["@keyword.conditional"] = { fg = s.keyword },
    ["@keyword.conditional.ternary"] = { fg = s.operator },
    ["@keyword.directive"] = { fg = s.keyword },
    ["@keyword.directive.define"] = { fg = s.keyword },

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = s.punctuation },
    ["@punctuation.bracket"] = { fg = s.punctuation },
    ["@punctuation.special"] = { fg = s.punctuation },

    -- Comments
    ["@comment"] = { fg = s.comment, italic = true },
    ["@comment.documentation"] = { fg = s.comment, italic = true },
    ["@comment.error"] = { fg = p.error, bold = true },
    ["@comment.warning"] = { fg = p.warning, bold = true },
    ["@comment.todo"] = { fg = p.black, bg = p.lime, bold = true },
    ["@comment.note"] = { fg = p.black, bg = p.cyan, bold = true },

    -- Markup (Markdown, etc.)
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = s.heading, bold = true },
    ["@markup.heading.1"] = { fg = s.heading, bold = true },
    ["@markup.heading.2"] = { fg = s.heading, bold = true },
    ["@markup.heading.3"] = { fg = s.heading, bold = true },
    ["@markup.heading.4"] = { fg = s.heading, bold = true },
    ["@markup.heading.5"] = { fg = s.heading, bold = true },
    ["@markup.heading.6"] = { fg = s.heading, bold = true },
    ["@markup.quote"] = { fg = p.comment, italic = true },
    ["@markup.math"] = { fg = s.constant },
    ["@markup.link"] = { fg = s.link },
    ["@markup.link.label"] = { fg = s.link },
    ["@markup.link.url"] = { fg = s.link, underline = true },
    ["@markup.raw"] = { fg = s.punctuation },
    ["@markup.raw.block"] = { fg = p.fg },
    ["@markup.list"] = { fg = s.punctuation },
    ["@markup.list.checked"] = { fg = p.green },
    ["@markup.list.unchecked"] = { fg = p.comment },

    -- Diff
    ["@diff.plus"] = { fg = p.green },
    ["@diff.minus"] = { fg = p.delete },
    ["@diff.delta"] = { fg = p.modified },

    -- Tags (HTML/JSX)
    ["@tag"] = { fg = s.tag },
    ["@tag.builtin"] = { fg = s.tag },
    ["@tag.attribute"] = { fg = s.attribute },
    ["@tag.delimiter"] = { fg = s.punctuation },

    -- Language-specific

    -- TypeScript/JavaScript
    ["@lsp.type.enum.typescript"] = { fg = s.type },
    ["@lsp.type.interface.typescript"] = { fg = s.interface },

    -- CSS
    ["@property.css"] = { fg = s.property },
    ["@string.css"] = { fg = s.type },
    ["@number.css"] = { fg = s.builtin },
    ["@type.css"] = { fg = s.selector },
    ["@function.css"] = { fg = s.builtin },

    -- JSON
    ["@label.json"] = { fg = s.property },

    -- YAML
    ["@field.yaml"] = { fg = s.property },

    -- TOML
    ["@property.toml"] = { fg = s.property },

    -- Lua
    ["@constructor.lua"] = { fg = s.punctuation },

    -- Bash
    ["@function.builtin.bash"] = { fg = s.builtin },
    ["@parameter.bash"] = { fg = s.parameter },
  }
end

return M
