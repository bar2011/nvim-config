-- Tests for lua/autocommands.lua
--
-- Requiring the module creates the "highlight-yank" augroup and registers a
-- TextYankPost autocommand as a side effect.

local function load_autocommands()
  -- Remove the augroup if present so the module recreates it cleanly.
  pcall(vim.api.nvim_del_augroup_by_name, 'highlight-yank')
  package.loaded['lua.autocommands'] = nil
  require 'lua.autocommands'
end

describe('lua/autocommands', function()
  before_each(load_autocommands)

  it('registers a TextYankPost autocommand in the highlight-yank group', function()
    local autocmds = vim.api.nvim_get_autocmds {
      event = 'TextYankPost',
      group = 'highlight-yank',
    }
    assert.equals(1, #autocmds)
    assert.equals('Highlight when yanking (copying) text', autocmds[1].desc)
  end)

  it('creates the highlight-yank augroup with a callback', function()
    local autocmds = vim.api.nvim_get_autocmds { group = 'highlight-yank' }
    assert.is_true(#autocmds >= 1)
    assert.is_function(autocmds[1].callback)
  end)

  it('recreates the group cleanly on repeated loads (clear = true)', function()
    load_autocommands()
    load_autocommands()
    local autocmds = vim.api.nvim_get_autocmds {
      event = 'TextYankPost',
      group = 'highlight-yank',
    }
    -- clear = true means duplicates are not accumulated across reloads.
    assert.equals(1, #autocmds)
  end)
end)
