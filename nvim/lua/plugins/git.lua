return {
  {
    'lewis6991/gitsigns.nvim',
    opts = function(_, opts)
      opts.current_line_blame_opts = { delay = 100 }

      local orig = opts.on_attach
      opts.on_attach = function(bufnr)
        require('config.git').maps(bufnr)
        if orig then
          pcall(orig, bufnr)
        end
      end

      return opts
    end,
  },
}
