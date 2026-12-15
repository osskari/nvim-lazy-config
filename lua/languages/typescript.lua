local lang_utils = require('languages.utils')

local info = {
  parser = 'typescript',
  lsp = 'tsc',
}

if not lang_utils.has_treesitter_parser(info.parser) then
  return
end

lang_utils.configure_if_exists(info.lsp, function()
  vim.lsp.enable('tsc')
end)
