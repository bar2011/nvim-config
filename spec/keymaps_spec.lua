-- Tests for lua/keymaps.lua
--
-- Requiring the module registers global keymaps and configures diagnostics as
-- a side effect. These tests clear any pre-existing mappings, load the module
-- fresh and assert that each expected mapping exists with the right target.

local function get_map(mode, lhs)
  for _, map in ipairs(vim.api.nvim_get_keymap(mode)) do
    if map.lhs == lhs then return map end
  end
  return nil
end

local function load_keymaps()
  -- init.lua sets <space> as the leader before loading keymaps; mirror that so
  -- <leader> mappings resolve deterministically to a leading space.
  vim.g.mapleader = ' '
  vim.g.maplocalleader = ' '
  -- Start from a clean slate so assertions reflect this module only.
  for _, mode in ipairs { 'n', 't' } do
    for _, map in ipairs(vim.api.nvim_get_keymap(mode)) do
      pcall(vim.keymap.del, mode, map.lhs)
    end
  end
  package.loaded['lua.keymaps'] = nil
  require 'lua.keymaps'
end

describe('lua/keymaps', function()
  before_each(load_keymaps)

  it('clears search highlight with <Esc> in normal mode', function()
    local map = get_map('n', '<Esc>')
    assert.is_not_nil(map)
    assert.is_truthy(map.rhs:find 'nohlsearch')
  end)

  it('maps - to open Netrw', function()
    local map = get_map('n', '-')
    assert.is_not_nil(map)
    assert.equals('Open Netrw', map.desc)
  end)

  it('maps <leader>g to open vim-fugitive', function()
    -- <leader> resolves to the space set as mapleader in the loader above.
    local map = get_map('n', ' g')
    assert.is_not_nil(map)
    assert.equals('Open Vim Fugitive', map.desc)
  end)

  it('maps <leader>q to the diagnostic quickfix list', function()
    local map = get_map('n', ' q')
    assert.is_not_nil(map)
    assert.equals('Open diagnostic [Q]uickfix list', map.desc)
  end)

  it('maps <Esc><Esc> to exit terminal mode', function()
    local map = get_map('t', '<Esc><Esc>')
    assert.is_not_nil(map)
    assert.equals('Exit terminal mode', map.desc)
  end)

  it('disables the arrow keys in normal mode', function()
    for _, lhs in ipairs { '<Left>', '<Right>', '<Up>', '<Down>' } do
      local map = get_map('n', lhs)
      assert.is_not_nil(map)
      assert.is_truthy(map.rhs:find 'move')
    end
  end)

  it('maps CTRL+<hjkl> for window navigation', function()
    local expected = {
      ['<C-H>'] = 'Move focus to the left window',
      ['<C-L>'] = 'Move focus to the right window',
      ['<C-J>'] = 'Move focus to the lower window',
      ['<C-K>'] = 'Move focus to the upper window',
    }
    for lhs, desc in pairs(expected) do
      local map = get_map('n', lhs)
      assert.is_not_nil(map)
      assert.equals(desc, map.desc)
    end
  end)

  it('configures diagnostics to prefer virtual lines over virtual text', function()
    -- vim.diagnostic.config() with no argument returns the current options.
    local cfg = vim.diagnostic.config()
    assert.is_false(cfg.update_in_insert)
    assert.is_true(cfg.severity_sort)
    assert.is_false(cfg.virtual_text)
    assert.is_true(cfg.virtual_lines)
  end)
end)
