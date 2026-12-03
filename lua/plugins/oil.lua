vim.pack.add({
  'https://github.com/stevearc/oil.nvim'
})

local oil = require('oil')

oil.setup()

vim.keymap.set('n', '<leader>ee', function() print(vim.fn.getcwd()) oil.open(vim.fn.getcwd()) end)
vim.keymap.set('n', '<leader>ef', oil.open)
