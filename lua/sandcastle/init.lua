-- Sandcastle Theme for Neovim
-- Inspired by the official CodeSandbox VS Code theme

local M = {}

M.options = {
  style = "default", -- "default" (high contrast) or "medium" (reduced contrast)
  transparent_background = false,
  terminal_colors = true,
  integrations = {
    telescope = true,
    cmp = true,
    gitsigns = true,
    nvim_tree = true,
    neo_tree = true,
    lualine = true,
    bufferline = true,
    indent_blankline = true,
    which_key = true,
    lazy = true,
    mason = true,
    notify = true,
    mini = true,
    native_lsp = true,
    treesitter = true,
  },
}

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", M.options, opts or {})
end

local function set_terminal_colors()
  local p = require("sandcastle.palette").colors

  -- Terminal color palette (0-15)
  vim.g.terminal_color_0 = p.black       -- black
  vim.g.terminal_color_1 = p.error       -- red
  vim.g.terminal_color_2 = p.green       -- green
  vim.g.terminal_color_3 = p.warning     -- yellow
  vim.g.terminal_color_4 = p.cyan        -- blue
  vim.g.terminal_color_5 = p.purple      -- magenta
  vim.g.terminal_color_6 = p.cyan        -- cyan
  vim.g.terminal_color_7 = p.fg          -- white

  -- Bright variants
  vim.g.terminal_color_8 = p.comment     -- bright black
  vim.g.terminal_color_9 = p.conflict    -- bright red
  vim.g.terminal_color_10 = p.neon_green -- bright green
  vim.g.terminal_color_11 = p.lime       -- bright yellow
  vim.g.terminal_color_12 = p.blue       -- bright blue
  vim.g.terminal_color_13 = p.purple_light -- bright magenta
  vim.g.terminal_color_14 = p.cyan       -- bright cyan
  vim.g.terminal_color_15 = p.white      -- bright white
end

local function set_highlights(groups)
  for group, settings in pairs(groups) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

local function load_integrations()
  local highlights = {}
  local integrations = M.options.integrations

  local integration_modules = {
    telescope = "sandcastle.integrations.telescope",
    cmp = "sandcastle.integrations.cmp",
    gitsigns = "sandcastle.integrations.gitsigns",
    nvim_tree = "sandcastle.integrations.nvim_tree",
    neo_tree = "sandcastle.integrations.neo_tree",
    bufferline = "sandcastle.integrations.bufferline",
    indent_blankline = "sandcastle.integrations.indent_blankline",
    which_key = "sandcastle.integrations.which_key",
    lazy = "sandcastle.integrations.lazy",
    mason = "sandcastle.integrations.mason",
    notify = "sandcastle.integrations.notify",
    mini = "sandcastle.integrations.mini",
  }

  for name, module in pairs(integration_modules) do
    if integrations[name] then
      local ok, integration = pcall(require, module)
      if ok and integration.get then
        highlights = vim.tbl_deep_extend("force", highlights, integration.get())
      end
    end
  end

  return highlights
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.g.colors_name = "sandcastle"
  vim.o.termguicolors = true
  vim.o.background = "dark"

  -- Clear cached modules so palette and groups pick up current options
  for mod_name, _ in pairs(package.loaded) do
    if mod_name:match("^sandcastle%.") then
      package.loaded[mod_name] = nil
    end
  end

  -- Apply selected style to palette
  require("sandcastle.palette").set_style(M.options.style)

  -- Load core highlight groups
  local editor = require("sandcastle.groups.editor").get()
  local syntax = require("sandcastle.groups.syntax").get()
  local treesitter = require("sandcastle.groups.treesitter").get()
  local lsp = require("sandcastle.groups.lsp").get()

  -- Apply highlights
  set_highlights(editor)
  set_highlights(syntax)
  set_highlights(treesitter)
  set_highlights(lsp)

  -- Load enabled integrations
  local integrations = load_integrations()
  set_highlights(integrations)

  -- Set terminal colors
  if M.options.terminal_colors then
    set_terminal_colors()
  end
end

return M
