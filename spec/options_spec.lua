-- Tests for lua/options.lua
--
-- The module has no return value; requiring it applies editor options as a
-- side effect. These tests load it in a fresh package.loaded state and assert
-- that every option it sets ends up with the expected value.

local function load_options()
  package.loaded['lua.options'] = nil
  require 'lua.options'
end

describe('lua/options', function()
  before_each(load_options)

  it('enables absolute and relative line numbers', function()
    assert.is_true(vim.o.number)
    assert.is_true(vim.o.relativenumber)
  end)

  it('enables mouse support in all modes', function() assert.equals('a', vim.o.mouse) end)

  it('hides the mode indicator', function() assert.is_false(vim.o.showmode) end)

  it('configures wrapping and break indent', function()
    assert.is_true(vim.o.wrap)
    assert.is_true(vim.o.breakindent)
  end)

  it('persists undo history to a file', function() assert.is_true(vim.o.undofile) end)

  it('uses smart, case-insensitive searching', function()
    assert.is_true(vim.o.ignorecase)
    assert.is_true(vim.o.smartcase)
  end)

  it('always shows the sign column', function() assert.equals('yes', vim.o.signcolumn) end)

  it('tunes update and mapped-sequence timings', function()
    assert.equals(250, vim.o.updatetime)
    assert.equals(300, vim.o.timeoutlen)
  end)

  it('opens new splits to the right and below', function()
    assert.is_true(vim.o.splitright)
    assert.is_true(vim.o.splitbelow)
  end)

  it('shows whitespace with configured listchars', function()
    assert.is_true(vim.o.list)
    local listchars = vim.opt.listchars:get()
    assert.equals('» ', listchars.tab)
    assert.equals('·', listchars.trail)
    assert.equals('␣', listchars.nbsp)
  end)

  it('previews substitutions in a split', function() assert.equals('split', vim.o.inccommand) end)

  it('highlights the cursor line', function() assert.is_true(vim.o.cursorline) end)

  it('keeps a scroll context of 10 lines', function() assert.equals(10, vim.o.scrolloff) end)

  it('confirms before discarding unsaved changes', function() assert.is_true(vim.o.confirm) end)

  it('configures netrw behaviour', function()
    assert.equals(0, vim.g.netrw_keepdir)
    assert.equals(30, vim.g.netrw_winsize)
    assert.equals(0, vim.g.netrw_banner)
    assert.equals('cp -r', vim.g.netrw_localcopydircmd)
  end)

  it('schedules clipboard syncing with the OS', function()
    -- The clipboard option is set inside vim.schedule, so it is only applied
    -- after the event loop runs the scheduled callback.
    vim.wait(100, function() return vim.o.clipboard == 'unnamedplus' end)
    assert.equals('unnamedplus', vim.o.clipboard)
  end)
end)
