local M = {}

M.github_url = function(org, repo)
  return 'https://github.com/' .. org .. '/' .. repo
end

M.codeberg_url = function (org, repo)
  return 'https://codeberg.org/' .. org .. '/' .. repo
end

return M
