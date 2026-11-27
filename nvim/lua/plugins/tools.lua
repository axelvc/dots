return {
  -- preview :<number> jumps
  { 'nacro90/numb.nvim', opts = {} },

  -- automatic indentation width
  { 'Darazaki/indent-o-matic' },

  -- buffer switcher
  {
    'serhez/bento.nvim',
    keys = { ';' },
    config = function()
      require('bento').setup()
      local api = require 'bento.api'
      api.register_expand_key ';'
      api.register_last_buffer_key ';'
      api.register_collapse_key '<Esc>'
      api.register_prev_page_key '['
      api.register_next_page_key ']'
      api.register_action('open', { key = '<CR>', action = api.actions.open })
      api.register_action('delete', { key = '<BS>', action = api.actions.delete })
      api.register_action('vsplit', { key = '|', action = api.actions.vsplit })
      api.register_action('split', { key = '_', action = api.actions.split })
      api.register_action('lock', { key = '*', action = api.actions.lock })
      api.set_default_action 'open'
    end,
  },

  -- trailing whitespace
  { 'nvim-mini/mini.trailspace', event = 'VeryLazy', opts = {} },

  -- git conflict resolution
  { 'akinsho/git-conflict.nvim', event = 'VimEnter', opts = {} },

  -- join / split objects
  {
    'Wansmer/treesj',
    keys = {
      {
        '<leader>js',
        function()
          require('treesj').split()
        end,
        desc = 'Split object',
      },
      {
        '<leader>jj',
        function()
          require('treesj').join()
        end,
        desc = 'Join object',
      },
    },
    opts = {
      use_default_keymaps = false,
      max_join_length = 300,
    },
  },
}
