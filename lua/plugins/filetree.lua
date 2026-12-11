vim.pack.add({
  'https://github.com/nvim-tree/nvim-tree.lua',
  'https://github.com/nvim-tree/nvim-web-devicons'
})

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({
  filters = {
    git_ignored = false,
  },
})

local api = require("nvim-tree.api")

vim.keymap.set("n", "<leader>et", api.tree.toggle)
