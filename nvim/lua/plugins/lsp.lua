return {
  -- LSP servers, diagnostics and keymaps
  {
    'neovim/nvim-lspconfig',
    init = function()
      require('config.diagnostics').setup()
      vim.lsp.enable 'sourcekit'
    end,
    opts = {
      diagnostics = {
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = vim.g.signs.error,
            [vim.diagnostic.severity.WARN] = vim.g.signs.warn,
            [vim.diagnostic.severity.INFO] = vim.g.signs.info,
            [vim.diagnostic.severity.HINT] = vim.g.signs.hint,
          },
          numhl = {
            [vim.diagnostic.severity.ERROR] = 'DiagnosticSignError',
            [vim.diagnostic.severity.WARN] = 'DiagnosticSignWarn',
            [vim.diagnostic.severity.INFO] = 'DiagnosticSignInfo',
            [vim.diagnostic.severity.HINT] = 'DiagnosticSignHint',
          },
        },
        update_in_insert = true,
        severity_sort = true,
        underline = true,
        virtual_text = {
          spacing = 0,
          prefix = vim.g.signs.debug,
          hl_mode = 'combine',
          format = function(diagnostic)
            if diagnostic.message:match 'Merge conflict' then
              return ''
            end
            return ('%s:%s - %s'):format(diagnostic.lnum + 1, diagnostic.col, diagnostic.message)
          end,
          severity = vim.diagnostic.severity.ERROR,
        },
        float = {
          source = false,
          format = function(diagnostic)
            if diagnostic.source == 'tsserver' then
              diagnostic.source = 'ts'
            end
            return ('[%s] %s:%s - %s'):format(
              diagnostic.source,
              diagnostic.lnum + 1,
              diagnostic.col,
              diagnostic.message
            )
          end,
        },
      },
      servers = {
        ['*'] = {
          capabilities = {
            textDocument = {
              foldingRange = {
                dynamicRegistration = false,
                lineFoldingOnly = true,
              },
            },
          },
          on_attach = function(client)
            if vim.tbl_contains({ 'angularls', 'vue_ls' }, client.name) then
              client.server_capabilities.foldingRangeProvider = false
            end
          end,
          keys = {
            { '<F2>', vim.lsp.buf.rename, desc = 'Rename' },
            { '<leader>r', vim.lsp.buf.rename, desc = 'Rename' },
            { 'K', vim.lsp.buf.hover, mode = { 'n', 'x', 'o' }, desc = 'Hover' },
            { '<C-k>', vim.lsp.buf.signature_help, desc = 'Signature help' },
            { '<leader>c', vim.lsp.buf.code_action, mode = { 'n', 'x' }, desc = 'Code action' },
            {
              '<leader>i',
              function()
                vim.diagnostic.open_float { scope = 'line' }
              end,
              desc = 'Line diagnostics',
            },
            {
              'gt',
              function()
                Snacks.picker.lsp_type_definitions()
              end,
              desc = 'Type definition',
            },
            {
              'gi',
              function()
                Snacks.picker.lsp_implementations()
              end,
              desc = 'Implementation',
            },
            {
              '<leader>f',
              function()
                require('conform').format { async = true, lsp_format = 'fallback' }
              end,
              mode = { 'n', 'v' },
              desc = 'Format code',
            },
          },
        },
        html = {
          filetypes = { 'html', 'css', 'javascript', 'htmlangular' },
        },
        angularls = {
          workspace_required = true,
        },
      },
    },
  },

  -- Formatter
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        lua = { 'stylua' },
        javascript = { 'biome', 'biome-check', 'biome-organize-imports' },
        typescript = { 'biome', 'biome-check', 'biome-organize-imports' },
        javascriptreact = { 'biome', 'biome-check', 'biome-organize-imports' },
        typescriptreact = { 'biome', 'biome-check', 'biome-organize-imports' },
        css = { 'biome', 'biome-check', 'biome-organize-imports' },
        less = { 'biome', 'biome-check', 'biome-organize-imports' },
        scss = { 'biome', 'biome-check', 'biome-organize-imports' },
        html = { 'biome', 'biome-check', 'biome-organize-imports' },
        htmlangular = { 'biome', 'biome-check', 'biome-organize-imports' },
        handlebars = { 'biome', 'biome-check', 'biome-organize-imports' },
        markdown = { 'biome', 'biome-check', 'biome-organize-imports' },
        svelte = { 'biome', 'biome-check', 'biome-organize-imports' },
        astro = { 'biome', 'biome-check', 'biome-organize-imports' },
        vue = { 'biome', 'biome-check', 'biome-organize-imports' },
        yaml = { 'biome', 'biome-check', 'biome-organize-imports' },
        json = { 'biome', 'biome-check', 'biome-organize-imports' },
        jsonc = { 'biome', 'biome-check', 'biome-organize-imports' },
        python = { 'ruff_fix', 'ruff_format', 'ruff_organize_imports' },
        rust = { 'rustfmt' },
      },
      formatters = {
        prettierd = {
          env = {
            PRETTIERD_DEFAULT_CONFIG = vim.fn.stdpath 'config' .. '/extra/.prettierrc.json',
          },
        },
        eslint_d = {
          require_cwd = true,
          cwd = function(_, ctx)
            return vim.fs.root(ctx.filename, {
              '.eslintrc',
              '.eslintrc.js',
              '.eslintrc.cjs',
              '.eslintrc.mjs',
              '.eslintrc.json',
              '.eslintrc.yaml',
            })
          end,
        },
      },
    },
  },

  -- Linting
  {
    'mfussenegger/nvim-lint',
    opts = {
      linters_by_ft = {
        javascript = { 'eslint_d' },
        typescript = { 'eslint_d' },
        javascriptreact = { 'eslint_d' },
        typescriptreact = { 'eslint_d' },
      },
    },
    init = function()
      -- LazyVim's nvim-lint config sets up the autocmds; patch the linter afterwards.
      vim.api.nvim_create_autocmd('User', {
        pattern = 'VeryLazy',
        once = true,
        callback = function()
          local ok, lint = pcall(require, 'lint')
          if not ok or type(lint.linters.eslint_d) ~= 'table' then
            return
          end

          lint.linters.eslint_d = require('lint.util').wrap(lint.linters.eslint_d, function(diagnostic)
            if diagnostic.message:lower():match 'no eslint configuration found' then
              return
            end
            return diagnostic
          end)
        end,
      })
    end,
  },

  -- Completions
  {
    'saghen/blink.cmp',
    dependencies = {
      'onsails/lspkind-nvim',
    },
    opts = {
      keymap = {
        preset = 'enter',
        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
      },
      completion = {
        menu = {
          draw = {
            components = {
              kind_icon = {
                text = function(ctx)
                  local icon = ctx.kind_icon

                  if vim.tbl_contains({ 'Path' }, ctx.source_name) then
                    icon = require('mini.icons').get('file', ctx.label) or icon
                  else
                    icon = require('lspkind').symbolic(ctx.kind, {
                      mode = 'symbol',
                      preset = 'codicons',
                    })
                  end

                  return icon .. ctx.icon_gap
                end,
              },
            },
          },
        },
      },
    },
  },
}
