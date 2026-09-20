require('mini.trailspace').setup {}
require('mini.move').setup {}
require('mini.comment').setup {
  ignore_blank_line = true,
  custom_commentstring = function()
    return require('ts_context_commentstring').calculate_commentstring() or vim.bo.commentstring
  end,
}
