vim.pack.add({
  { src = "https://github.com/ibhagwan/fzf-lua" },
})

local fzf = require('fzf-lua')

fzf.register_ui_select()

vim.keymap.set('n', '<leader>ff', fzf.files)
vim.keymap.set('n', '<leader>fb', fzf.buffers)
vim.keymap.set('n', '<leader>fg', fzf.live_grep_native)
vim.keymap.set('n', '<leader>fG', function() fzf.live_grep_native({ resume = true }) end)
vim.keymap.set('n', '<leader>fq', fzf.lgrep_quickfix)
vim.keymap.set('n', '<leader>fh', fzf.helptags)
