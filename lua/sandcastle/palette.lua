-- Sandcastle Theme (inspired by CodeSandbox) Palette
-- Ported from the official CodeSandbox VS Code theme

local M = {}

-- Raw colors from CodeSandbox VS Code theme
M.colors = {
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
}

-- Semantic aliases for easier use
M.semantic = {
  -- Syntax
  keyword = M.colors.purple,
  storage = M.colors.purple,
  modifier = M.colors.purple,
  builtin = M.colors.purple,
  tag = M.colors.purple,
  type_primitive = M.colors.purple,

  func = M.colors.neon_green,
  func_call = M.colors.neon_green,
  selector = M.colors.neon_green,
  attr_value = M.colors.neon_green,

  string = M.colors.soft_green,
  escape = M.colors.soft_green,
  link = M.colors.soft_green,

  constant = M.colors.cyan,
  number = M.colors.cyan,
  template = M.colors.cyan,
  interface = M.colors.cyan,
  css_var = M.colors.cyan,

  type = M.colors.purple_light,
  attribute = M.colors.purple_light,
  unit = M.colors.purple_light,

  operator = M.colors.mint,
  heading = M.colors.mint,

  variable = M.colors.white,
  parameter = M.colors.white,
  property = M.colors.white,
  text = M.colors.fg,

  comment = M.colors.comment,
  punctuation = M.colors.punctuation,

  -- UI
  ui_bg = M.colors.black,
  ui_bg_alt = M.colors.bg,
  ui_fg = M.colors.fg,
  ui_fg_dim = M.colors.fg_dark,
  ui_border = M.colors.bg_widget,
  ui_accent = M.colors.lime,
  ui_accent_hover = M.colors.lime_bright,
  ui_selection = M.colors.bg_visual,

  -- Diagnostics
  diag_error = M.colors.error,
  diag_warn = M.colors.warning,
  diag_info = M.colors.cyan,
  diag_hint = M.colors.mint,

  -- Git
  git_add = M.colors.green,
  git_change = M.colors.modified,
  git_delete = M.colors.delete,
  git_conflict = M.colors.conflict,
  git_ignored = M.colors.ignored,
}

-- Convenience: merge colors and semantic for easy access
function M.get()
  return vim.tbl_extend("force", M.colors, M.semantic)
end

return M
