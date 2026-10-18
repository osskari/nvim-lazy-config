local utils = require("utils")
-- add deps
vim.pack.add({ utils.url("github", "catgoose/nvim-colorizer.lua") })

-- configuration
vim.opt.termguicolors = true

require("colorizer").setup({
  filetypes = {
    "*",
    qml = {
      parsers = {
        hex = {
          hash_aarrggbb = true,
        },
      },
    },
  },

  options = {
    display = {
      mode = "background",
    },
    parsers = {
      names = { enable = false },
      hex = {
        default = true,
      },
    },
  },
})
