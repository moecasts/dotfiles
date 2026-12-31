return {
  recommended = {
    ft = { 'gritql' },
    root = { 'biome.json', 'biome.jsonc', '.grit' },
  },

  desc = 'GritQL support',

  {
    'nvim-treesitter/nvim-treesitter',
    opts = function(_, opts)
      vim.filetype.add({
        extension = {
          grit = 'gritql',
        },
      })

      vim.api.nvim_create_autocmd('User', {
        group = vim.api.nvim_create_augroup('editor_treesitter_gritql', { clear = true }),
        pattern = 'TSUpdate',
        callback = function()
          require('nvim-treesitter.parsers').gritql = {
            install_info = {
              url = 'https://github.com/biomejs/tree-sitter-gritql',
              branch = 'main',
              queries = 'queries',
            },
          }
        end,
      })

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('editor_gritql_ft', { clear = true }),
        pattern = 'gritql',
        callback = function(ev)
          vim.bo[ev.buf].commentstring = '// %s'
        end,
      })

      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { 'gritql' })
    end,
  },
}
