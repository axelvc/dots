local map = vim.keymap.set

local function mapdata(spec)
  pcall(function()
    require('which-key').add(spec)
  end)
end

-- Save
map({ 'n', 'v' }, '<C-s>', ':update<CR>', { silent = true })
map('i', '<C-s>', '<C-o>:w<CR>', { silent = true })
map({ 'n', 'v' }, '<leader><C-s>', ':noautocmd up<CR>', { silent = true, desc = 'Save without format' })

-- Select all
map({ 'n', 'v' }, '<C-a>', 'gg<S-v>G')

-- Leave insert mode
map('i', '<C-c>', '<Esc>')

-- Increment / decrement
map({ 'n', 'v' }, '+', '<C-a>')
map({ 'n', 'v' }, '-', '<C-x>')

-- Paste without yanking
map('v', 'p', '"_dP')

-- Clear search highlight
map('n', '<C-h>', ':nohlsearch<CR>', { silent = true })

-- Don't clobber registers on delete
map('n', 'x', '"_x')
map('n', 'X', '"_X')

-- Command history
map('c', '<M-k>', '<Up>')
map('c', '<M-j>', '<Down>')

-- Tabs
map('n', '[t', 'gT', { noremap = true, desc = 'Previous tab' })
map('n', ']t', 'gt', { noremap = true, desc = 'Next tab' })

-- Buffers
map('n', 'H', ':bprevious<CR>', { desc = 'Focus previous buffer', silent = true })
map('n', 'L', ':bnext<CR>', { desc = 'Focus next buffer', silent = true })

-- Reload buffer
map('n', '<C-e>', ':e!<CR>', { desc = 'Reload buffer', silent = true })

-- Explorer
map('n', '<C-n>', function()
  Snacks.explorer()
end, { desc = 'Toggle explorer', silent = true })
map('n', '<C-m>', function()
  Snacks.picker.git_status()
end, { desc = 'Git status', silent = true })

-- Join / split
mapdata { '<leader>j', group = 'Join Utils' }

-- Comment
local ctrl_slash = vim.fn.has 'wsl' == 1 and '<C-_>' or '<C-/>'
map('v', ctrl_slash, 'gc', { remap = true })
map('n', ctrl_slash, 'gcc', { remap = true })

-- unito
map('n', '<leader>p', function()
  require('unito').toggle()
end, { desc = 'Toggle px/rem' })
map('n', '<leader>P', function()
  require('unito').toggle_preview()
end, { desc = 'Preview px/rem' })

-- Notifications
map('n', '<leader>n', function()
  Snacks.notifier.hide()
end, { desc = 'Hide notifications' })

-- Pickers
map('n', '<leader><C-r>', function()
  Snacks.picker.resume()
end, { desc = 'Resume last picker' })
map('n', '<C-p>', function()
  Snacks.picker.files()
end, { desc = 'Find file' })
map('n', '<leader><leader>', function()
  Snacks.picker()
end, { desc = 'Pickers' })

-- Zen mode
map('n', '<leader>z', function()
  Snacks.zen()
end, { desc = 'Zen Mode' })

-- flash.nvim
map({ 'n', 'x', 'o' }, 'gs', function()
  require('flash').jump()
end, { desc = 'Flash' })
map({ 'n', 'x', 'o' }, 'gS', function()
  require('flash').treesitter()
end, { desc = 'Flash Treesitter' })
map('o', 'r', function()
  require('flash').remote()
end, { desc = 'Remote Flash' })
map({ 'o', 'x' }, 'R', function()
  require('flash').treesitter_search()
end, { desc = 'Treesitter Search' })
map('c', '<C-f>', function()
  require('flash').toggle()
end, { desc = 'Toggle Flash Search' })

-- Terminal
map('n', '<leader>gt', function()
  Snacks.terminal.toggle 'gitui'
end, { desc = 'Git-UI' })
map({ 'n', 't' }, '<C-Bslash>', function()
  Snacks.terminal.toggle()
end, { desc = 'Toggle terminal' })
map('t', "<C-'>", '<C-\\><C-n>', { desc = 'Normal mode terminal', noremap = true, silent = true })

-- Git groups
mapdata {
  { '<leader>gc', group = 'Conflict' },
}

-- Markdown group
mapdata { '<leader>m', group = 'Markdown' }
