-- Run current file by filetype: nvim split terminal, or VS Code terminal under vscode-neovim.
local runners = { python = 'python3', lua = 'lua', javascript = 'node', sh = 'bash' }

return function()
  local runner = runners[vim.bo.filetype]
  if not runner then
    return vim.notify('No runner for filetype: ' .. vim.bo.filetype, vim.log.levels.WARN)
  end
  vim.cmd 'silent! write'
  local file = vim.fn.expand '%:p'
  local cmd = ('cd %s && %s %s'):format(vim.fn.shellescape(vim.fn.fnamemodify(file, ':h')), runner, vim.fn.shellescape(file))
  if vim.g.vscode then
    local vscode = require 'vscode'
    vscode.call 'workbench.action.terminal.focus'
    vscode.call('workbench.action.terminal.sendSequence', { args = { { text = cmd .. '\n' } } })
  else
    vim.cmd('botright 15split | terminal ' .. cmd)
  end
end
