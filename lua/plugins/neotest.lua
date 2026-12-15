local utils = require('utils')

vim.pack.add({
  utils.github_url('nvim-neotest', 'neotest'),
  utils.github_url('nvim-neotest', 'nvim-nio'),
  utils.github_url('antoinemadec', 'FixCursorHold.nvim'),
  utils.github_url('nsidorenco', 'neotest-vstest'),
})

local neotest = require('neotest')

neotest.setup({
  adapters = {
    require("neotest-vstest")
  }
})

vim.keymap.set('n', '<leader>tr', neotest.run.run)
vim.keymap.set('n', '<leader>tf', function() neotest.run.run(vim.fn.expand('%')) end)
vim.keymap.set('n', '<leader>td', function () neotest.run.run({vim.fn.expand("%"), strategy = "dap"}) end)
vim.keymap.set('n', '<leader>tl', neotest.run.run_last)
vim.keymap.set('n', '<leader>ts', neotest.summary.toggle)
