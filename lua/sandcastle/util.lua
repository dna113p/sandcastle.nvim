-- Color utility functions for CodeSandbox theme

local M = {}

-- Convert hex color to RGB table
function M.hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return {
    r = tonumber(hex:sub(1, 2), 16),
    g = tonumber(hex:sub(3, 4), 16),
    b = tonumber(hex:sub(5, 6), 16),
  }
end

-- Convert RGB table to hex string
function M.rgb_to_hex(rgb)
  return string.format("#%02x%02x%02x", rgb.r, rgb.g, rgb.b)
end

-- Blend two colors together
-- fg: foreground color (hex)
-- bg: background color (hex)
-- alpha: 0.0 (all bg) to 1.0 (all fg)
function M.blend(fg, bg, alpha)
  local fg_rgb = M.hex_to_rgb(fg)
  local bg_rgb = M.hex_to_rgb(bg)

  local function blend_channel(fg_c, bg_c)
    local result = (alpha * fg_c) + ((1 - alpha) * bg_c)
    return math.floor(math.min(math.max(0, result), 255) + 0.5)
  end

  return M.rgb_to_hex({
    r = blend_channel(fg_rgb.r, bg_rgb.r),
    g = blend_channel(fg_rgb.g, bg_rgb.g),
    b = blend_channel(fg_rgb.b, bg_rgb.b),
  })
end

-- Darken a color by blending with black (or custom dark color)
function M.darken(hex, amount, dark)
  dark = dark or "#000000"
  return M.blend(dark, hex, amount)
end

-- Lighten a color by blending with white (or custom light color)
function M.lighten(hex, amount, light)
  light = light or "#ffffff"
  return M.blend(light, hex, amount)
end

-- Add transparency to a highlight group
function M.transparent(hl, bg)
  if bg then
    hl.bg = "NONE"
  else
    hl.fg = "NONE"
  end
  return hl
end

return M
