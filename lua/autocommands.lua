--  See `:help lua-guide-autocommands`

local utils = require 'utils'

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = utils.augroup 'highlight-yank',
  callback = function() vim.hl.on_yank() end,
})
