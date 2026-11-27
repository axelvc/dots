vim.api.nvim_create_user_command('Whitespace', function()
  require('mini.trailspace').trim()
end, { desc = 'Trim trailing whitespace' })

vim.api.nvim_create_user_command('Format', function(args)
  require('conform').format {
    async = true,
    lsp_format = 'fallback',
    range = args.count ~= -1 and { start = { args.line1, 0 }, ['end'] = { args.line2, 0 } } or nil,
  }
end, { range = true, desc = 'Format buffer or range' })
