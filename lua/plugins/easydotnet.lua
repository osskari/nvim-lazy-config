local utils = require('utils')

vim.pack.add({
  utils.github_url('GustavEikaas', 'easy-dotnet.nvim'),
  utils.github_url('nvim-lua', 'plenary.nvim'),
  utils.github_url('folke', 'snacks.nvim'),
})

require('easy-dotnet').setup({
  test_runner = {
    auto_start_testrunner = false,
  }
})
