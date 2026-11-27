local group = vim.api.nvim_create_augroup('Core', { clear = true })

-- Don't continue comments on new lines
vim.api.nvim_create_autocmd('BufNew', {
  group = group,
  callback = function()
    vim.opt_local.formatoptions:remove { 'c', 'r', 'o' }
  end,
})

-- Open help in a vertical split on the right
vim.api.nvim_create_autocmd('BufEnter', {
  group = group,
  pattern = '*.txt',
  callback = function(args)
    if vim.bo[args.buf].buftype == 'help' and not vim.b[args.buf].opened then
      vim.cmd 'wincmd L'
      vim.b[args.buf].opened = true
      vim.api.nvim_create_autocmd('BufDelete', {
        buffer = args.buf,
        once = true,
        callback = function()
          vim.b[args.buf].opened = nil
        end,
      })
    end
  end,
})

-- Search stays case-insensitive while typing a command
vim.api.nvim_create_autocmd('CmdlineEnter', {
  group = group,
  callback = function()
    vim.o.smartcase = false
  end,
})
vim.api.nvim_create_autocmd('CmdlineLeave', {
  group = group,
  callback = function()
    vim.o.smartcase = true
  end,
})

-- Start terminals in insert mode
vim.api.nvim_create_autocmd('TermOpen', {
  group = group,
  callback = function()
    vim.cmd.startinsert()
  end,
})

-- Attach personal git maps to file buffers. Gitsigns does not always run its
-- `on_attach` for the first buffer it auto-attaches to while lazy-loading.
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].buftype ~= '' then
      return
    end

    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        require('config.git').maps(args.buf)
      end
    end)
  end,
})

require 'config.commands'
