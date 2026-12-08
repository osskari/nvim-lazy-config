local utils = require('utils')

vim.pack.add({
  utils.github_url('saghen', 'blink.lib'),
  utils.github_url('saghen', 'blink.cmp'),
  utils.github_url('rafamadriz', 'friendly-snippets'),
})

local cmp = require('blink.cmp')

cmp.build():pwait()

cmp.setup({
  keymap = {
    preset = "super-tab",
  },
  completion = {
    documentation = {
      auto_show = true,
    },
    menu = {
      draw = {
        columns = {
          {
            "label",
            "label_description",
            gap = 1,
          },
          {
            "kind_icon",
            "kind",
          },
        },
      },
    },
  },
  signature = { enabled = true },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
    per_filetype = {
      sql = { "dadbod" },
    },
    providers = {
      dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
      snippets = {
        opts = {
          friendly_snippets = true,
        },
      },
    },
  },
})
