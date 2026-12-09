local utils = require('utils')

vim.pack.add({
  utils.github_url('romus204', 'tree-sitter-manager.nvim')
})

require('tree-sitter-manager').setup()
