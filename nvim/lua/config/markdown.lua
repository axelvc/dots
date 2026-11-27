local M = {}

---@param opts { buf: integer }
function M.attach(opts)
  local md = require 'render-markdown'

  vim.keymap.set('n', '<leader>mt', md.toggle, { buffer = opts.buf, desc = 'Toggle preview' })
  vim.keymap.set('n', '<leader>me', md.enable, { buffer = opts.buf, desc = 'Enable preview' })
  vim.keymap.set('n', '<leader>md', md.disable, { buffer = opts.buf, desc = 'Disable preview' })
  vim.keymap.set('n', '<leader>me', md.expand, { buffer = opts.buf, desc = 'Expand conceal' })
  vim.keymap.set('n', '<leader>mc', md.contract, { buffer = opts.buf, desc = 'Contract conceal' })
end

return M
