local M = {}

---@param name string
local function gs(name, ...)
  local args = { ... }
  return function()
    require('gitsigns')[name](unpack(args))
  end
end

---Buffer-local git mappings shared by gitsigns and the rest of the config.
---@param buffer integer
function M.maps(buffer)
  -- external
  vim.keymap.set('n', '<leader>gg', function()
    Snacks.picker.git_status()
  end, { buffer = buffer, desc = 'Git status' })

  -- conflict
  vim.keymap.set('n', '<leader>gcc', function()
    require('git-conflict').choose 'ours'
  end, { buffer = buffer, desc = 'Current' })
  vim.keymap.set('n', '<leader>gci', function()
    require('git-conflict').choose 'theirs'
  end, { buffer = buffer, desc = 'Incoming' })
  vim.keymap.set('n', '<leader>gcb', function()
    require('git-conflict').choose 'both'
  end, { buffer = buffer, desc = 'Both' })
  vim.keymap.set('n', '<leader>gcr', function()
    require('git-conflict').choose 'none'
  end, { buffer = buffer, desc = 'Reset' })

  vim.keymap.set('n', '[c', function()
    require('git-conflict').find_prev 'ours'
  end, { buffer = buffer, desc = 'Previous git conflict' })
  vim.keymap.set('n', ']c', function()
    require('git-conflict').find_next 'ours'
  end, { buffer = buffer, desc = 'Next git conflict' })

  -- navigation
  vim.keymap.set('n', '[g', gs('nav_hunk', 'prev'), { buffer = buffer, desc = 'Previous git hunk' })
  vim.keymap.set('n', ']g', gs('nav_hunk', 'next'), { buffer = buffer, desc = 'Next git hunk' })

  -- stage / reset
  vim.keymap.set({ 'n', 'v' }, '<leader>ga', gs 'stage_hunk', { buffer = buffer, desc = 'Stage hunk' })
  vim.keymap.set({ 'n', 'v' }, '<leader>gr', gs 'reset_hunk', { buffer = buffer, desc = 'Reset hunk' })
  vim.keymap.set('n', '<leader>gA', gs 'stage_buffer', { buffer = buffer, desc = 'Stage buffer' })
  vim.keymap.set('n', '<leader>gR', gs 'reset_buffer', { buffer = buffer, desc = 'Undo buffer' })

  -- diff
  vim.keymap.set('n', '<leader>gi', gs 'preview_hunk_inline', { buffer = buffer, desc = 'Preview diff hunk' })
  vim.keymap.set('n', '<leader>gd', gs 'diffthis', { buffer = buffer, desc = 'Diff buffer' })

  -- blame
  vim.keymap.set('n', '<leader>gb', gs 'blame_line', { buffer = buffer, desc = 'Blame line' })
  vim.keymap.set('n', '<leader>gB', gs 'toggle_current_line_blame', { buffer = buffer, desc = 'Toggle blame line' })

  -- select inner hunk
  vim.keymap.set({ 'x', 'o' }, 'ig', gs 'select_hunk', { buffer = buffer, desc = 'inner git hunk' })
end

return M
