vim.pack.add({
  'https://github.com/folke/snacks.nvim'
})

local snacks = require('snacks')

snacks.setup({
  lazygit = { enabled = true },
  terminal = {
    enabled = true,
    win = {
      style = "terminal",
      position = "float",
      border = "rounded",
      height = 0.8,
      width = 0.8,
    },
  },
})

vim.keymap.set('n', '<leader>lg', function() Snacks.lazygit() end)
vim.keymap.set('n', '<leader>ll', function() Snacks.lazygit.log() end)
vim.keymap.set('n', '<leader>lf', function() Snacks.lazygit.log_file() end)

vim.keymap.set({ "n", "t" }, "<c-t>", function() Snacks.terminal.toggle(nil, {}) end)
