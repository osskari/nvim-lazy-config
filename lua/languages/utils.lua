local tsm_utils = require('tree-sitter-manager.util')
local mason_registry = require('mason-registry')

local M = {}

M.has_treesitter_parser = function (name)
  return tsm_utils.is_installed(name)
end

M.mason_installed = function (name)
  return mason_registry.is_installed(name)
end

M.configure_if_exists = function (mason_name, config)
  if not mason_registry.is_installed(mason_name) then
    return
  end

  return config()
end

return M
