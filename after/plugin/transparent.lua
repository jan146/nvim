require("transparent").setup({ -- Optional, you don't have to run setup.
  groups = { -- table: default groups
    'Normal', 'NormalNC', 'Comment', 'Constant', 'Special', 'Identifier',
    'Statement', 'PreProc', 'Type', 'Underlined', 'Todo', 'String', 'Function',
    'Conditional', 'Repeat', 'Operator', 'Structure', 'LineNr', 'NonText',
    'SignColumn', 'CursorLine', 'CursorLineNr',
    'EndOfBuffer',
  },
  extra_groups = {
    "NvimTreeNormal", "NvimTreeNormalNC", "NvimTreeNormalSB", "NvimTreeFolderIcon",
  }, -- table: additional groups that should be cleared
  exclude_groups = {
    "NormalFloat",
    'StatusLine', 'StatusLineNC',
  }, -- table: groups you don't want to clear
})

-- Toggle transparency
vim.api.nvim_set_keymap('n', '<Leader>t<Leader>', ':TransparentToggle<CR>', {noremap = true, silent = true})

