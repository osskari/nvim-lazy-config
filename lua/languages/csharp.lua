local lang_utils = require('languages.utils')

local info = {
  parser = 'c_sharp',
  lsp = 'roslyn-language-server',
  debugger = 'netcoredbg',
}

-- check if treesitter installed
if not lang_utils.has_treesitter_parser(info.parser) then
  return
end

lang_utils.configure_if_exists(info.lsp, function()
  vim.lsp.enable('roslyn_ls')
end)

lang_utils.configure_if_exists(info.debugger, function()
  local dap = require('dap')
  local fzf = require('fzf-lua')
  local cached

  local function async(fn)
    return coroutine.create(function(co)
      local resumed = false
      fn(function(value)
        if resumed then return end
        resumed = true
        coroutine.resume(co, value)
      end)
    end)
  end

  local function pick(opts, on_select, on_cancel)
    local picked = false
    fzf.files(vim.tbl_extend('force', {
      file_icons = false,
      git_icons = false,
      actions = {
        default = function(selected)
          picked = true
          on_select(selected[1])
        end,
      },
      winopts = {
        on_close = function()
          vim.schedule(function()
            if not picked then on_cancel() end
          end)
        end,
      },
    }, opts))
  end

  local function ensure_project(done)
    if cached then return done() end
    pick({
      prompt = 'csproj> ',
      cmd = 'fd --type f --extension csproj',
    }, function(path)
      local projdir = vim.fn.getcwd() .. '/' .. vim.fs.dirname(path)
      local projname = vim.fn.fnamemodify(path, ':t:r')
      cached = {
        program = projdir .. '/bin/Debug/net11.0/' .. projname .. '.dll',
        cwd = projdir,
      }
      done()
    end, function() done(dap.ABORT) end)
  end

  local function ensure_env(done)
    if cached.env then return done() end
    pick({
      prompt = 'appsettings> ',
      cwd = cached.cwd,
      cmd = "fd --type f --glob 'appsettings*.json'",
    }, function(path)
      -- appsettings.Development.json -> Development; appsettings.json -> no override
      local env = vim.fs.basename(path):match('^appsettings%.(.+)%.json$')
      cached.env = env
          and { ASPNETCORE_ENVIRONMENT = env, DOTNET_ENVIRONMENT = env }
          or {}
      done()
    end, function() done(dap.ABORT) end)
  end

  local function field(name)
    return function()
      return async(function(done)
        ensure_project(function(abort)
          if abort then return done(abort) end
          done(cached[name])
        end)
      end)
    end
  end

  local function env()
    return async(function(done)
      ensure_project(function(abort)
        if abort then return done(abort) end
        ensure_env(function(abort2)
          if abort2 then return done(abort2) end
          done(cached.env)
        end)
      end)
    end)
  end

  local function clear_cache()
    cached = nil
  end

  dap.listeners.after.event_terminated['csharp_cache'] = clear_cache
  dap.listeners.after.event_exited['csharp_cache'] = clear_cache
  dap.listeners.after.disconnect['csharp_cache'] = clear_cache

  dap.adapters.coreclr = {
    type = 'executable',
    command = 'netcoredbg',
    args = { '--interpreter=vscode' },
  }

  dap.configurations.cs = {
    {
      type = 'coreclr',
      name = 'launch - netcoredbg',
      request = 'launch',
      program = field('program'),
      cwd = field('cwd'),
      env = env,
    }
  }
end)
