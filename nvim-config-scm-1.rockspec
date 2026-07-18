-- Minimal rockspec used only to run the busted test suite (e.g. via
-- `luarocks test` in CI). This is not a publishable rock.
rockspec_format = '3.0'
package = 'nvim-config'
version = 'scm-1'
source = {
  url = 'git+https://github.com/bar2011/nvim-config.git',
}
description = {
  summary = 'Personal Neovim configuration (kickstart.nvim fork).',
  homepage = 'https://github.com/bar2011/nvim-config',
  license = 'MIT',
}
dependencies = {
  'lua == 5.1',
}
test_dependencies = {
  'nlua',
}
test = {
  type = 'busted',
}
build = {
  type = 'builtin',
}
