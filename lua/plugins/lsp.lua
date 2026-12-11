local utils = require('utils')

vim.pack.add({
  utils.github_url('neovim', 'nvim-lspconfig'),
  utils.github_url('mason-org', 'mason.nvim'),
})

require('mason').setup()

vim.diagnostic.config({
  virtual_text = {
    spacing = 2,
    prefix = "●",
    source = "if_many",
  },
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = "",
      [vim.diagnostic.severity.INFO] = "",
    },
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspMappings", {}),
  callback = function(ev)
    local keymap = vim.keymap.set
    local bufnr = ev.buf

    local opts = {
      noremap = true,
      silent = true,
      buffer = bufnr,
    }

    keymap("n", "K", vim.lsp.buf.hover, opts)                  -- hover docs
    keymap("n", "gd", vim.lsp.buf.definition, opts)            -- goto definition
    keymap("n", "gD", vim.lsp.buf.declaration, opts)           -- goto declaration
    keymap("n", "gi", vim.lsp.buf.implementation, opts)        -- goto implementation
    keymap("n", "<leader>go", vim.lsp.buf.type_definition, opts) -- go to type definition
    keymap("n", "<leader>gr", vim.lsp.buf.references, opts)    -- go to references
    keymap("n", "<leader>gs", vim.lsp.buf.signature_help, opts) -- signature help
    keymap("n", "<leader>cr", vim.lsp.buf.rename, opts)        -- rename symbol
    keymap({ "n", "x" }, "<leader>cf", function()
      vim.lsp.buf.format({ async = true })
    end, opts)                                             -- format buffer
    keymap("n", "Q", vim.diagnostic.open_float, opts)      -- cursor diagnostic
    keymap("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, opts) -- previous diagnostic
    keymap("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, opts) -- next diagnostic

    -- fzf binds
    local fzf = require("fzf-lua")
    keymap("n", "<leader>ca", fzf.lsp_code_actions, opts) -- code action
    keymap("n", "<leader>fd", fzf.lsp_finder, opts)
    keymap("n", "<leader>fr", fzf.lsp_references, opts)
    keymap("n", "<leader>ft", fzf.lsp_typedefs, opts)
    keymap("n", "<leader>fs", fzf.lsp_document_symbols, opts)
    keymap("n", "<leader>fS", fzf.lsp_workspace_symbols)
    keymap("n", "<leader>fi", fzf.lsp_implementations, opts)
  end,
})

-- lua binch
vim.lsp.config('lua_ls', {
  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if
        path ~= vim.fn.stdpath('config')
        and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
      then
        return
      end
    end

    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        -- Tell the language server which version of Lua you're using (most
        -- likely LuaJIT in the case of Neovim)
        version = 'LuaJIT',
        -- Tell the language server how to find Lua modules same way as Neovim
        -- (see `:h lua-module-load`)
        path = {
          'lua/?.lua',
          'lua/?/init.lua',
        },
      },
      -- Make the server aware of Neovim runtime files
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          -- For LSP Settings Type Annotations: https://github.com/neovim/nvim-lspconfig#lsp-settings-type-annotations
          vim.api.nvim_get_runtime_file("lua/lspconfig", false)[1],
        },
        -- Or pull in all of 'runtimepath'.
        -- NOTE: this is a lot slower and will cause issues when working on
        -- your own configuration.
        -- See https://github.com/neovim/nvim-lspconfig/issues/3189
        -- library = vim.api.nvim_get_runtime_file('', true),
      },
    })
  end,
  settings = {
    Lua = {},
  },
})

vim.lsp.enable('lua_ls')


vim.lsp.enable('tsc')
