local Filetype = {}

function Filetype.picker()
  local icons = require 'mini.icons'
  local items = {}

  local fts = vim.fn.getcompletion('', 'filetype')
  table.sort(fts)

  for _, ft in ipairs(fts) do
    local icon, hl = icons.get('filetype', ft)
    items[#items + 1] = {
      icon = icon,
      icon_hl = hl,
      text = ft,
    }
  end

  Snacks.picker.pick {
    title = 'Filetypes',
    layout = { preset = 'select' },
    items = items,
    format = function(item)
      return {
        { (item.icon or '') .. ' ', item.icon_hl },
        { item.text, 'SnacksPickerText' },
      }
    end,
    confirm = function(picker, item)
      picker:close()
      if item then
        vim.bo.filetype = item.text
      end
    end,
  }
end

---@class TabItem
---@field icon string
---@field filetype string
---@field on_click function

---@param data TabItem
local function tab_item(data)
  return {
    function()
      return data.icon .. ' '
    end,
    color = function()
      return vim.o.filetype == data.filetype and 'ActiveItem' or ''
    end,
    on_click = data.on_click,
  }
end

local function conflict_count()
  return require('git-conflict').conflict_count(vim.api.nvim_get_current_buf())
end

return {
  -- Statusline
  {
    'nvim-lualine/lualine.nvim',
    opts = function()
      return {
        options = {
          section_separators = { left = '▙', right = '▟' },
          component_separators = { left = '|', right = '' },
          padding = 1,
          globalstatus = true,
        },
        sections = {
          lualine_a = {
            {
              'mode',
              padding = 2,
              fmt = function(str)
                local short_mode = str:sub(1, 1)
                for letter in str:gmatch '-%w' do
                  short_mode = short_mode .. letter
                end
                return short_mode
              end,
            },
          },
          lualine_b = {},
          lualine_c = {
            {
              'branch',
              icon = '',
              padding = { left = 2, right = 1 },
              on_click = function()
                Snacks.picker.git_branches()
              end,
            },
            { 'diff', symbols = { added = ' ', modified = ' ', removed = ' ' } },
            {
              function()
                return ' ' .. conflict_count()
              end,
              cond = function()
                return conflict_count() > 0
              end,
            },
            {
              'diagnostics',
              sources = { 'nvim_diagnostic' },
              always_visible = false,
              symbols = vim.g.signs,
              on_click = function()
                Snacks.picker.diagnostics()
              end,
            },
          },
          lualine_x = {
            {
              function()
                return 'Recording @' .. vim.fn.reg_recording()
              end,
              cond = function()
                return vim.fn.reg_recording() ~= ''
              end,
              color = 'Recording',
              separator = { right = '|' },
            },
            {
              'filetype',
              on_click = Filetype.picker,
              separator = '|',
            },
            tab_item {
              icon = '',
              filetype = 'snacks_picker_input',
              on_click = function()
                Snacks.picker.files()
              end,
            },
            tab_item {
              icon = '',
              filetype = 'snacks_terminal',
              on_click = function()
                Snacks.terminal.toggle()
              end,
            },
            tab_item {
              icon = '󰙅',
              filetype = 'snacks_picker_list',
              on_click = function()
                Snacks.explorer()
              end,
            },
          },
          lualine_y = {},
          lualine_z = {},
        },
      }
    end,
  },

  -- Floating file name
  {
    'b0o/incline.nvim',
    opts = {
      render = function(props)
        local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ':t')
        local modified = vim.bo[props.buf].modified

        return {
          modified and { '  ', group = 'WarningMsg' } or '',
          ' ' .. filename .. ' ',
          group = modified and 'WarningMsg' or 'NormalFloat',
        }
      end,
    },
  },

  -- Command line
  {
    'folke/noice.nvim',
    opts = {
      cmdline = {
        view = 'cmdline_popup',
        format = {
          search_down = { icon = ' ' },
          search_up = { icon = ' ' },
          input = {
            icon = '',
            opts = {
              prompt = '',
              text = { top = 'Rename' },
            },
          },
          replace = {
            pattern = "^:('<,'>)%%?s/",
            icon = ' ',
            ft = 'regex',
            opts = {
              border = {
                text = { top = ' Replace ' },
              },
            },
          },
          replace_selection = {
            pattern = "^:('<,'>)%%?s/",
            icon = ' ',
            ft = 'regex',
            opts = {
              border = {
                text = { top = ' Replace Selection' },
              },
            },
          },
        },
      },
      lsp = {
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true,
        },
      },
      routes = {
        { filter = { event = 'msg_show', find = 'Already at %w+ change' }, mode = 'mini' },
        { filter = { event = 'msg_show', find = '; %w+ #%d+' }, skip = true },
        { filter = { event = 'msg_show', find = 'clipboard' }, mode = 'mini' },
        { filter = { event = 'notify', find = 'No information available' }, skip = true },
        { filter = { event = 'msg_show', kind = 'wmsg', find = 'search hit %w+' }, skip = true },
        { filter = { event = 'msg_show', find = 'written' }, view = 'mini' },
      },
      presets = {
        command_palette = false,
        lsp_doc_border = true,
      },
    },
  },

  -- Key hints
  {
    'folke/which-key.nvim',
    opts = {
      show_help = false,
      show_keys = false,
      layout = { align = 'center' },
      disable = {
        filetypes = { 'snacks_picker_list', 'snacks_picker_input' },
      },
    },
  },

  -- Color previews
  {
    'catgoose/nvim-colorizer.lua',
    opts = {
      filetypes = { '*' },
      user_default_options = {
        names = true,
        RRGGBBAA = true,
        css = true,
        tailwind = 'lsp',
      },
      buftypes = {},
    },
  },

  -- Markdown rendering
  {
    'MeanderingProgrammer/markdown.nvim',
    main = 'render-markdown',
    opts = {
      file_types = { 'markdown', 'mdx', 'Avante' },
      on = {
        attach = function(opts)
          require('config.markdown').attach(opts)
        end,
      },
    },
  },

  -- Dashboard, notifications, pickers, etc.
  {
    'folke/snacks.nvim',
    opts = function(_, opts)
      local merge = vim.tbl_deep_extend
      opts.zen = merge('force', opts.zen or {}, { toggles = { dim = false } })
      opts.bufdelete = merge('force', opts.bufdelete or {}, { enabled = true })
      opts.indent = merge('force', opts.indent or {}, {
        enabled = true,
        animate = { enabled = false },
      })
      opts.input = merge('force', opts.input or {}, { enabled = true })
      opts.scroll = merge('force', opts.scroll or {}, { enabled = false })
      opts.words = merge('force', opts.words or {}, {
        enabled = true,
        debounce = 100,
      })
      opts.statuscolumn = merge('force', opts.statuscolumn or {}, {
        enabled = true,
        folds = {
          open = true,
          git_hl = true,
        },
      })
      opts.notifier = merge('force', opts.notifier or {}, {
        enabled = true,
        icons = {
          error = vim.g.signs.error,
          warn = vim.g.signs.warn,
          info = vim.g.signs.info,
          debug = vim.g.signs.debug,
          trace = vim.g.signs.trace,
        },
        top_down = false,
      })
      opts.dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = ' ', desc = 'New File', key = 'i', action = ':ene | startinsert' },
            { icon = ' ', desc = 'Config', key = '.', action = ':edit $MYVIMRC | cd %:p:h' },
            { icon = ' ', desc = 'Exit', key = 'q', action = ':quitall!' },
          },
          header = [[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣷⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀    ⠀
⠀⠀⠀⠀⠀⠀⠀⣀⣶⣿⣿⣿⣿⣿⣿⣷⣶⣶⣶⣦⣀⡀⠀⢀⣴⣇⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀
⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀
⠀⠀⠀⣴⣿⣿⣿⣿⠛⣿⣿⣿⣿⣿⣿⣿⣿⡿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠀⠀⠀
⠀⠀⣾⣿⣿⣿⣿⣿⣶⣿⣯⣭⣬⣉⣽⣿⣿⣄⣼⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀
⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄
⢸⣿⣿⣿⣿⠟⠋⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠁⣿⣿⣿⣿⡿⠛⠉⠉⠉⠉⠁
⠘⠛⠛⠛⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠛⠛⠛⠃⠀
        ]],
        },
      }
      opts.picker = merge('force', opts.picker or {}, {
        enabled = true,
        prompt = '  ',
        exclude = { 'node_modules' },
        layout = {
          preset = function()
            return vim.o.columns >= 150 and 'default' or 'vertical'
          end,
        },
        formatters = {
          file = { filename_first = true },
        },
      })
      return opts
    end,
  },
}
