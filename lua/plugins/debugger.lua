local utils = require('utils')

vim.pack.add({
  utils.codeberg_url('mfussenegger', 'nvim-dap'),
  utils.github_url('nvim-neotest', 'nvim-nio'),
  utils.github_url('rcarriga', 'nvim-dap-ui')
})

local dap = require('dap')
local widgets = require('dap.ui.widgets')

vim.keymap.set('n', '<F5>', dap.continue)
vim.keymap.set('n', '<F10>', dap.step_over)
vim.keymap.set('n', '<F11>', dap.step_into)
vim.keymap.set('n', '<F12>', dap.step_out)
vim.keymap.set('n', '<leader>b', dap.toggle_breakpoint)
vim.keymap.set({ 'n', 'v' }, '<Leader>dh', widgets.hover)

local dap_ui = require('dapui')

dap_ui.setup({
  expand_lines = true,
  controls = { enabled = false },
  floating = { border = "rounded" },
  render = {
    max_type_length = 60,
    max_value_lines = 200,
  },
  layouts = {
    {
      elements = {
        { id = "scopes", size = 0.5 },
        { id = "repl",   size = 0.5 },
      },
      size = 15,
      position = "bottom",
    },
  },
})

dap.listeners.after.event_initialized['dapui_config'] = function() dap_ui.open() end
dap.listeners.before.event_terminated['dapui_config'] = function() dap_ui.close() end
dap.listeners.before.event_exited['dapui_config'] = function() dap_ui.close() end
dap.listeners.after.disconnect['dapui_config'] = function() dap_ui.close() end


vim.fn.sign_define('DapBreakpoint',
  {
    text = '⚪',
    texthl = 'DapBreakpointSymbol',
    linehl = 'DapBreakpoint',
    numhl = 'DapBreakpoint'
  })

vim.fn.sign_define('DapStopped',
  {
    text = '🔴',
    texthl = 'yellow',
    linehl = 'DapBreakpoint',
    numhl = 'DapBreakpoint'
  })
vim.fn.sign_define('DapBreakpointRejected',
  {
    text = '⭕',
    texthl = 'DapStoppedSymbol',
    linehl = 'DapBreakpoint',
    numhl = 'DapBreakpoint'
  })
