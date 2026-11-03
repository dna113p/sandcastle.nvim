# sandcastle.nvim

A dark Neovim colorscheme inspired by the [CodeSandbox VS Code theme](https://github.com/codesandbox/vscode-theme).

## Features

- Two styles: high contrast (default) and medium contrast
- Dark theme with lime green accents
- Tree-sitter and LSP semantic token support
- 12+ plugin integrations out of the box
- Transparent background option

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "dna113p/sandcastle.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("sandcastle").setup()
    vim.cmd.colorscheme("sandcastle")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "dna113p/sandcastle.nvim",
  config = function()
    require("sandcastle").setup()
    vim.cmd.colorscheme("sandcastle")
  end,
}
```

## Configuration

```lua
require("sandcastle").setup({
  style = "default",              -- "default" (high contrast) or "medium" (reduced contrast)
  transparent_background = false, -- set to true for transparent background
  terminal_colors = true,         -- set terminal colors (0-15)
  integrations = {
    telescope = true,
    cmp = true,
    gitsigns = true,
    nvim_tree = true,
    neo_tree = true,
    bufferline = true,
    indent_blankline = true,
    which_key = true,
    lazy = true,
    mason = true,
    notify = true,
    mini = true,
  },
})
-- Note: Tree-sitter and LSP highlights are always loaded.
```

## Supported Plugins

- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [mason.nvim](https://github.com/williamboman/mason.nvim)
- [nvim-notify](https://github.com/rcarriga/nvim-notify)
- [mini.nvim](https://github.com/echasnovski/mini.nvim)

## Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Lime | `#edffa5` | Accents, UI highlights |
| Neon Green | `#CDF861` | Functions |
| Soft Green | `#BFD084` | Strings |
| Mint | `#b3e8b4` | Operators |
| Purple | `#A390FF` | Keywords |
| Light Purple | `#CABEFF` | Types |
| Cyan | `#7AD9FB` | Constants |

## Inspiration & Credits

This colorscheme is inspired by and based on the color palette from the official [CodeSandbox VS Code theme](https://github.com/codesandbox/vscode-theme), which is licensed under the Apache 2.0 license.

## License

MIT
