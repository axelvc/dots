return {
  -- LazyVim plugins we don't use
  { 'akinsho/bufferline.nvim', enabled = false },
  { 'folke/trouble.nvim', enabled = false },
  { 'folke/todo-comments.nvim', enabled = false },
  { 'MagicDuck/grug-far.nvim', enabled = false },
  { 'folke/persistence.nvim', enabled = false },
  { 'nvim-neo-tree/neo-tree.nvim', enabled = false },

  -- Native s/S, flash on gs/gS instead
  {
    'folke/flash.nvim',
    keys = {
      { 's', false, mode = { 'n', 'x', 'o' } },
      { 'S', false, mode = { 'n', 'o', 'x' } },
    },
  },

  -- nvim-surround style mappings, without stealing gs
  {
    'nvim-mini/mini.surround',
    opts = {
      mappings = {
        add = 'ys',
        delete = 'ds',
        replace = 'cs',
        find = '',
        find_left = '',
        highlight = '',
        update_n_lines = '',
      },
    },
  },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    opts = {
      highlight = {
        disable = { 'terminal' },
      },
    },
  },
  {
    'nvim-ts-autotag',
    opts = {
      aliases = {
        mdx = 'html',
      },
    },
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    opts = {
      mode = 'cursor',
      max_lines = 1,
      trim_scope = 'outer',
      multiwindow = true,
    },
  },
}
