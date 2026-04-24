-- everforest
-- https://github.com/neanias/everforest

---@module 'Lazy'
---@type LazySpec
return { -- You can easily change to a different colorscheme.
  -- Change the name of the colorscheme plugin below, and then
  -- change the command in the config to whatever the name of that colorscheme is.
  --
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  'neanias/everforest-nvim',
  priority = 1000, -- Make sure to load this before all the other start plugins.
  config = function()
    ---@diagnostic disable-next-line: missing-fields
    require('everforest').setup {
      background = 'hard',
      transparent_background_level = 0,
      italics = true,
      disable_italic_comments = false,
      inlay_hints_background = 'dimmed',
      on_highlights = function(hl, palette)
        hl['@string.special.symbol.ruby'] = { link = '@field' }
        hl['DiagnosticUnderlineWarn'] = { undercurl = true, sp = palette.yellow }
      end,
    }

    -- Load the colorscheme here.
    vim.cmd.colorscheme 'everforest'
  end,
}
