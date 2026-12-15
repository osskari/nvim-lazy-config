local utils = require('utils')

vim.pack.add({
  utils.github_url('Aasim-A', 'scrollEOF.nvim'),
})

local eof = require('scrollEOF')

eof.setup()
