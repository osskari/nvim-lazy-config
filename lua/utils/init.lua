local M = {}

M.github_url = function(org, repo)
  return 'https://github.com/' .. org .. '/' .. repo
end

return M
