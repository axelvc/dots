local events = require("neo-tree.events")

local function on_move(data)
  Snacks.rename.on_rename_file(data.source, data.destination)
end

require('neo-tree').setup {
  close_if_last_window = true,
  hide_root_node = true,
  sources = {
    'filesystem',
    'git_status',
  },
  log_level = 'error',
  window = {
    auto_expand_width = true,
    -- position = 'right',
    width = 45,
    mappings = {
      ['o'] = 'open',
      ['<M-p>'] = { 'toggle_preview', config = { uset_float = false, use_image_nvim = true } },
    },
  },
  filesystem = {
    follow_current_file = {
      enabled = true,
    },
    use_libuv_file_watcher = true,
  },
  event_handlers = {
    { event = events.FILE_MOVED,   handler = on_move },
    { event = events.FILE_RENAMED, handler = on_move },
    {
      event = events.FILE_OPENED,
      handler = function() --auto close
        require('neo-tree.command').execute { action = 'close' }
      end,
    },
  },
  default_component_configs = {
    indent = {
      with_expanders = false,
    },
    icon = {
      use_filtered_colors = true,
      folder_closed = ' ',
      folder_open = ' ',
      folder_empty = ' ',
      folder_empty_open = ' ',
      default = '',
    },
    git_status = {
      symbols = {
        added = 'A',
        deleted = 'D',
        modified = 'M',
        renamed = 'R',
        untracked = 'U',
        ignored = 'I',
        unstaged = 'M',
        staged = 'A',
        conflict = 'C',
      },
    },
    modified = {
      symbol = '●',
    },
  },
}
