return {
  {
    'overseer.nvim',
    auto_enable = true,

    keys = {
      {
        '<leader>oo',
        '<cmd>OverseerToggle<cr>',
        desc = 'Overseer Tasks',
      },
      {
        '<leader>or',
        '<cmd>OverseerRun<cr>',
        desc = 'Run Task',
      },
      {
        '<leader>os',
        '<cmd>OverseerShell<cr>',
        desc = 'Run Shell Command',
      },
      {
        '<leader>oa',
        '<cmd>OverseerTaskAction<cr>',
        desc = 'Task Action',
      },
    },

    after = function(_)
      local overseer = require('overseer')

      overseer.setup()

      vim.api.nvim_create_user_command('Make', function(params)
        local cmd, num_subs = vim.o.makeprg:gsub('%$%*', params.args)

        if num_subs == 0 then
          cmd = cmd .. ' ' .. params.args
        end

        local task = overseer.new_task({
          cmd = vim.fn.expandcmd(cmd),
          components = {
            {
              'on_output_quickfix',
              open = not params.bang,
              open_height = 8,
              errorformat = vim.o.errorformat,
            },
            'default',
          },
        })

        task:start()
      end, {
        desc = 'Run makeprg asynchronously through Overseer',
        nargs = '*',
        bang = true,
      })
    end,
  },
}
