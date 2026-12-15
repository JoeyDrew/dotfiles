return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
  },
	{
	  "max397574/better-escape.nvim",
	  config = function()
	    require("better_escape").setup()
	  end,
	},
	{
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    config = true
    -- use opts = {} for passing setup options
    -- this is equivalent to setup({}) function
  },
  {
    url = 'https://codeberg.org/andyg/leap.nvim',
    config = function()
      -- Jump
      vim.keymap.set({ 'n', 'x', 'o' }, 's',  '<Plug>(leap)')
      vim.keymap.set('n',               'S',  '<Plug>(leap-from-window)')

      -- Visit (jump - operate - jump back)
      vim.keymap.set({ 'n', 'x', 'o' }, 'gs', '<Plug>(leap-visit)')
      vim.keymap.set({ 'x', 'o' },      'ar', '<Plug>(leap-visit-text-object)')
      vim.keymap.set({ 'x', 'o' },      'ir', '<Plug>(leap-visit-inner-text-object)')

      vim.keymap.set('o', 'rr', function()
        return (vim.v.count == 0 and '1' or '') .. '<Plug>(leap-visit)'
      end, { expr = true })

      vim.api.nvim_create_autocmd('User', {
        pattern = 'VisitDone',
        group = vim.api.nvim_create_augroup('Visit', {}),
        callback = function(event)
          if
            event.data.register:match('["*+]')
            and (event.data.mode:match('^[vV\22]') or (vim.v.operator == 'y'))
          then
            vim.cmd('normal! p')
          end
        end,
      })

      -- Treeselect
      vim.keymap.set({ 'x', 'o' }, 'an', function()
        require('leap.treesitter').select {
          opts = require('leap.user').with_traversal_keys('n', 'N')
        }
      end)
    end,
  },
}
