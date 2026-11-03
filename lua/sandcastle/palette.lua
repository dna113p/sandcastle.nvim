-- Sandcastle Theme (inspired by CodeSandbox) Palette
-- Ported from the official CodeSandbox VS Code theme

local M = {}

-- Style palettes: each key is a style name mapping to raw colors
local styles = {
  default = {
    -- Backgrounds (dark to light)
    black = "#000000",
    bg = "#151515",
    bg_dark = "#0F0E0E",
    bg_widget = "#252526",
    bg_menu = "#333333",
    bg_visual = "#373737",

    -- Foregrounds (bright to dim)
    white = "#ffffff",
    fg = "#e5e5e5",
    fg_dim = "#c5c5c5",
    fg_dark = "#999999",
    fg_darker = "#808080",
    comment = "#6f6f6f",
    punctuation = "#86897A",
    line_nr = "#858585",
    ignored = "#585858",

    -- Accent: Greens (CodeSandbox signature)
    lime = "#edffa5",
    lime_bright = "#dcff50",
    neon_green = "#CDF861",
    soft_green = "#BFD084",
    mint = "#b3e8b4",
    green = "#9FE7A0",

    -- Accent: Purples
    purple = "#A390FF",
    purple_light = "#CABEFF",
    purple_focus = "#AD9CFF",
    purple_dark = "#5d3fe0",

    -- Accent: Blues
    cyan = "#7AD9FB",
    blue = "#3794ff",

    -- Status colors
    error = "#f48771",
    warning = "#F7CC66",
    delete = "#C54444",
    conflict = "#ED6C6C",
    modified = "#DD763C",
    debug_bg = "#563300",

    -- Special
    none = "NONE",
  },

  medium = {
    -- Backgrounds (raised, less contrast)
    black = "#1a1a1a",
    bg = "#282828",
    bg_dark = "#1e1e1e",
    bg_widget = "#333333",
    bg_menu = "#3c3c3c",
    bg_visual = "#424242",

    -- Foregrounds (softened)
    white = "#e0e0e0",
    fg = "#d4d4d4",
    fg_dim = "#b0b0b0",
    fg_dark = "#8a8a8a",
    fg_darker = "#757575",
    comment = "#6a6a6a",
    punctuation = "#7a7d70",
    line_nr = "#787878",
    ignored = "#555555",

    -- Accent: Greens (toned down)
    lime = "#d4e890",
    lime_bright = "#c8e050",
    neon_green = "#b5d85a",
    soft_green = "#a8b87a",
    mint = "#9ad09c",
    green = "#8ccc8e",

    -- Accent: Purples (softened)
    purple = "#9585e0",
    purple_light = "#b5abe0",
    purple_focus = "#9d8ee0",
    purple_dark = "#5238c0",

    -- Accent: Blues (softened)
    cyan = "#6ec2e0",
    blue = "#3080d8",

    -- Status colors (slightly muted)
    error = "#d87a68",
    warning = "#ddb85c",
    delete = "#b03c3c",
    conflict = "#d46060",
    modified = "#c86a35",
    debug_bg = "#4a2c00",

    -- Special
    none = "NONE",
  },
}

-- Build semantic aliases from a colors table
local function build_semantic(c)
  return {
    -- Syntax
    keyword = c.purple,
    storage = c.purple,
    modifier = c.purple,
    builtin = c.purple,
    tag = c.purple,
    type_primitive = c.purple,

    func = c.neon_green,
    func_call = c.neon_green,
    selector = c.neon_green,
    attr_value = c.neon_green,

    string = c.soft_green,
    escape = c.soft_green,
    link = c.soft_green,

    constant = c.cyan,
    number = c.cyan,
    template = c.cyan,
    interface = c.cyan,
    css_var = c.cyan,

    type = c.purple_light,
    attribute = c.purple_light,
    unit = c.purple_light,

    operator = c.mint,
    heading = c.mint,

    variable = c.white,
    parameter = c.white,
    property = c.white,
    text = c.fg,

    comment = c.comment,
    punctuation = c.punctuation,

    -- UI
    ui_bg = c.black,
    ui_bg_alt = c.bg,
    ui_fg = c.fg,
    ui_fg_dim = c.fg_dark,
    ui_border = c.bg_widget,
    ui_accent = c.lime,
    ui_accent_hover = c.lime_bright,
    ui_selection = c.bg_visual,

    -- Diagnostics
    diag_error = c.error,
    diag_warn = c.warning,
    diag_info = c.cyan,
    diag_hint = c.mint,

    -- Git
    git_add = c.green,
    git_change = c.modified,
    git_delete = c.delete,
    git_conflict = c.conflict,
    git_ignored = c.ignored,
  }
end

-- Set the active style and populate M.colors / M.semantic
function M.set_style(style)
  local c = styles[style]
  if not c then
    vim.notify("sandcastle: unknown style '" .. style .. "', falling back to 'default'", vim.log.levels.WARN)
    c = styles.default
  end
  M.colors = c
  M.semantic = build_semantic(c)
end

-- Initialize with default style
M.set_style("default")

-- Convenience: merge colors and semantic for easy access
function M.get()
  return vim.tbl_extend("force", M.colors, M.semantic)
end

return M
