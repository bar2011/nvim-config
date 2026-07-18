-- utils
-- Small shared helpers used across the configuration to avoid repeating
-- common boilerplate (autocommand groups, buffer-local keymaps, etc.).

local M = {}

--- Create (or clear) an autocommand group.
--- Defaults to `{ clear = true }`, which is the common case throughout this config.
---@param name string
---@param opts? vim.api.keyset.create_augroup
---@return integer
function M.augroup(name, opts) return vim.api.nvim_create_augroup(name, opts or { clear = true }) end

--- Build a buffer-local keymap setter.
--- The returned function mirrors `vim.keymap.set`, but always forces
--- `opts.buffer = bufnr` and optionally prefixes `opts.desc` with `desc_prefix`.
---@param bufnr integer
---@param desc_prefix? string
---@return fun(mode: string|string[], lhs: string, rhs: string|function, opts?: table)
function M.buf_keymap(bufnr, desc_prefix)
  return function(mode, lhs, rhs, opts)
    opts = opts or {}
    opts.buffer = bufnr
    if desc_prefix and opts.desc then opts.desc = desc_prefix .. opts.desc end
    vim.keymap.set(mode, lhs, rhs, opts)
  end
end

return M
