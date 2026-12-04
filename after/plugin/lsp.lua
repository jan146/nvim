local lsp_zero = require('lsp-zero')

lsp_zero.on_attach(function(client, bufnr)
  -- see :help lsp-zero-keybindings
  -- to learn the available actions
  -- lsp_zero.default_keymaps({buffer = bufnr})
  local opts = {buffer = bufnr}

  vim.keymap.set('n', '<leader>li', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
  vim.keymap.set('n', '<leader>ld', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
  vim.keymap.set('n', '<leader>lD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
  -- vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
  vim.keymap.set('n', '<leader>lt', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
  vim.keymap.set('n', '<leader>lu', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
  vim.keymap.set('n', '<leader>ls', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
  vim.keymap.set('n', '<leader>lr', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
  vim.keymap.set({'n', 'x'}, '<leader>lf', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
  -- vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
  vim.keymap.set('n', '<leader>es', '<cmd>lua vim.diagnostic.open_float()<cr>', opts)
  vim.keymap.set('n', '<leader>ep', '<cmd>lua vim.diagnostic.goto_prev()<cr>', opts)
  vim.keymap.set('n', '<leader>en', '<cmd>lua vim.diagnostic.goto_next()<cr>', opts)
end)

vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        diagnosticMode = "openFilesOnly",
        useLibraryCodeForTypes = true,
        logLevel = "Trace", -- ["Error", "Warning", "Information", or "Trace"]
      }
    }
  },
  root_markers = {"pyrightconfig.json"}
})

-- to learn how to use mason.nvim
-- read this: https://github.com/VonHeikemen/lsp-zero.nvim/blob/v4.x/doc/md/guides/integrate-with-mason-nvim.md
require('mason').setup({})
require('mason-lspconfig').setup({
  ensure_installed = {
      "tailwindcss", "ts_ls", "cssls", "html", "vue_ls",
      "lua_ls", "basedpyright", "clangd",
      "bashls",
  },
  handlers = {
    function(server_name)
      -- local lspconfig = require("lspconfig")
      -- lspconfig[server_name].setup({})
      vim.lsp.config[server_name] = {}
    end,
    ts_ls = function()
      local vue_typescript_plugin = require('mason-registry')
        .get_package('vue-language-server')
        :get_install_path()
        .. '/node_modules/@vue/language-server'
        .. '/node_modules/@vue/typescript-plugin'

      vim.lsp.config.tsserver = {
        init_options = {
          plugins = {
            {
              name = "@vue/typescript-plugin",
              location = vue_typescript_plugin,
              languages = {'javascript', 'typescript', 'vue'}
            },
          }
        },
        filetypes = {
          'javascript',
          'javascriptreact',
          'javascript.jsx',
          'typescript',
          'typescriptreact',
          'typescript.tsx',
          'vue',
        },
      }
    end,
  },
})

vim.api.nvim_create_user_command("LspInfo", function()
  vim.cmd("checkhealth vim.lsp")
end, {})

-- Completions
local cmp = require('cmp')
local compare = require('cmp.config.compare')
-- Custom comparator function to give priority to completions ending with '='
local function comparator_assignable (entry1, entry2)
  local word1 = entry1.completion_item.label
  local word2 = entry2.completion_item.label
  local ends_with_equal1 = word1:sub(-1) == '='
  local ends_with_equal2 = word2:sub(-1) == '='
  if ends_with_equal1 ~= ends_with_equal2 then
    return ends_with_equal1
  end
  return nil
end
cmp.setup({
  sources = {
    {name = 'nvim_lsp'},
  },
  mapping = cmp.mapping.preset.insert({
    -- confirm completion
    ['<CR>'] = cmp.mapping.confirm({select = true}),
    -- show available completions
    ['<C-Space>'] = cmp.mapping.complete(),
  }),
  sorting = {
    comparators = {
      comparator_assignable,
      compare.offset,
      compare.exact,
      -- compare.scopes,
      compare.score,
      compare.recently_used,
      compare.locality,
      compare.kind,
      -- compare.sort_text,
      compare.length,
      compare.order,
    },
  }
})

vim.diagnostic.config({
    -- Keep diagnostics column in insert mode
    -- This prevents the column from disappearing in insert and reappearing in normal mode
    -- Which is very annoying and distracting
    -- update_in_insert = true,
    -- Although, it will still jump if column is not present in normal mode
    -- So just disable the column ...
    signs = false;
})
