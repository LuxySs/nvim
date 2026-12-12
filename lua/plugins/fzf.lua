return {
  'fzf-lua',
  cmd = 'FzfLua',
  keys = {
    { '<leader>ff', '<cmd>FzfLua files<cr>', desc = 'Find files' },
    { '<leader>sg', '<cmd>FzfLua live_grep<cr>', desc = 'Live grep' },
    { '<leader>,', '<cmd>FzfLua buffers<cr>', desc = 'Find buffers' },
  },
  after = function()
    require('fzf-lua').setup({})
  end,
}
