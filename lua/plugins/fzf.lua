local function picker(name, opts)
  return function()
    require('fzf-lua')[name](opts)
  end
end

return {
  'fzf-lua',
  auto_enable = true,
  cmd = 'FzfLua',

  keys = {
    -- Top Pickers
    { '<leader><space>', picker('global'), desc = 'Smart Find Files' },
    { '<leader>,', picker('buffers'), desc = 'Buffers' },
    { '<leader>/', picker('live_grep'), desc = 'Grep' },
    { '<leader>:', picker('command_history'), desc = 'Command History' },

    -- Buffers and Files
    { '<leader>ff', picker('files'), desc = 'Find Files' },
    { '<leader>fg', picker('git_files'), desc = 'Find Git Files' },
    { '<leader>fr', picker('oldfiles'), desc = 'Recent Files' },
    { '<leader>sb', picker('lines'), desc = 'Buffer Lines' },
    { '<leader>sl', picker('loclist'), desc = 'Location List' },
    { '<leader>sq', picker('quickfix'), desc = 'Quickfix List' },

    -- Search
    { '<leader>sg', picker('live_grep'), desc = 'Grep' },
    { '<leader>sw', picker('grep_cword'), mode = 'n', desc = 'Search Word' },
    { '<leader>sw', picker('grep_visual'), mode = 'x', desc = 'Search Selection' },
    { '<leader>s/', picker('search_history'), desc = 'Search History' },

    -- Git
    { '<leader>gb', picker('git_branches'), desc = 'Git Branches' },
    { '<leader>gl', picker('git_commits'), desc = 'Git Log' },
    { '<leader>gs', picker('git_status'), desc = 'Git Status' },
    { '<leader>gS', picker('git_stash'), desc = 'Git Stash' },
    { '<leader>gd', picker('git_diff'), desc = 'Git Diff (Hunks)' },
    { '<leader>gf', picker('git_bcommits'), desc = 'Git Log File' },
    { '<leader>gw', picker('git_worktrees'), desc = 'Git Worktrees' },

    -- LSP / Diagnostics
    { 'grd', picker('lsp_definitions'), desc = 'Goto Definition' },
    { 'grD', picker('lsp_declarations'), desc = 'Goto Declaration' },
    { 'grr', picker('lsp_references'), desc = 'References' },
    { 'gri', picker('lsp_implementations'), desc = 'Goto Implementation' },
    { 'grt', picker('lsp_typedefs'), desc = 'Goto Type Definition' },
    { '<leader>ss', picker('lsp_document_symbols'), desc = 'Document Symbols' },
    { '<leader>sS', picker('lsp_workspace_symbols'), desc = 'Workspace Symbols' },
    { '<leader>sd', picker('diagnostics_workspace'), desc = 'Diagnostics' },
    { '<leader>sD', picker('diagnostics_document'), desc = 'Buffer Diagnostics' },

    -- Neovim API
    { '<leader>s"', picker('registers'), desc = 'Registers' },
    { '<leader>sa', picker('autocmds'), desc = 'Autocmds' },
    { '<leader>sc', picker('command_history'), desc = 'Command History' },
    { '<leader>sC', picker('commands'), desc = 'Commands' },
    { '<leader>sh', picker('helptags'), desc = 'Help Pages' },
    { '<leader>sH', picker('highlights'), desc = 'Highlights' },
    { '<leader>sj', picker('jumps'), desc = 'Jumps' },
    { '<leader>sk', picker('keymaps'), desc = 'Keymaps' },
    { '<leader>sm', picker('marks'), desc = 'Marks' },
    { '<leader>sM', picker('manpages'), desc = 'Man Pages' },
    { '<leader>sR', picker('resume'), desc = 'Resume' },
    { '<leader>su', picker('undotree'), desc = 'Undo History' },
    { '<leader>uC', picker('colorschemes'), desc = 'Colorschemes' },
  },

  after = function()
    require('fzf-lua').setup({
      ui_select = {},

      keymap = {
        fzf = {
          true,
          -- Use <c-q> to select all items and add them to the quickfix list
          ['ctrl-q'] = 'select-all+accept',
        },
      },
    })
  end,
}
