return {
  {
    'mini.ai',
    auto_enable = true,
    after = function(_)
      local spec_treesitter = require('mini.ai').gen_spec.treesitter

      require('mini.ai').setup({
        custom_textobjects = {
          m = spec_treesitter({
            a = '@function.outer',
            i = '@function.inner',
          }),
          c = spec_treesitter({
            a = '@class.outer',
            i = '@class.inner',
          }),
          s = spec_treesitter({
            a = '@local.scope',
            i = '@local.scope',
          }),
        },
      })
    end,
  },

  {
    'mini.surround',
    auto_enable = true,
    after = function(_)
      require('mini.surround').setup({})
    end,
  },
}
