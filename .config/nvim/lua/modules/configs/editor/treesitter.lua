return function()
  require('nvim-treesitter').setup {}

  require('nvim-treesitter').install(require('core.settings').treesitter_deps)
end
