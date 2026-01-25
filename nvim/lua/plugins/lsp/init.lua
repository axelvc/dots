require 'plugins.lsp.diagnostic'

require('mason').setup()
require('mason-lspconfig').setup()

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.foldingRange = {
  dynamicRegistration = false,
  lineFoldingOnly = true
}

local exclude_folding = Set:new { 'angularls', 'vue_ls' }
vim.lsp.config('*', {
  capabilities = capabilities,
  on_attach = function(server, buffer)
    -- disable folding
    if exclude_folding:has(server.name) then
      server.server_capabilities.foldingRangeProvider = false
    end

    _G.lsp_maps(buffer)
  end
})

vim.lsp.config('html', {
  filetypes = { 'html', 'css', 'javascript', 'htmlangular' },
})

vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    },
  },
})

vim.lsp.config('angularls', {
  workspace_required = true,
})

vim.lsp.enable('sourcekit')

vim.lsp.config('rust_analyzer', {
  on_attach = function(_, bufnr)
    _G.lsp_maps(bufnr)
  end
})

local vue_plugin = {
  name = '@vue/typescript-plugin',
  location = vim.fn.expand('~/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin'),
  languages = { 'vue' },
  configNamespace = 'typescript',
}

vim.lsp.config('vtsls', {
  filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          vue_plugin,
        },
      },
    },
  },
})
