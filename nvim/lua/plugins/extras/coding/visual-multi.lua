return {
  -- better cursors
  {
    'mg979/vim-visual-multi',
    keys = {
      { '<C-n>', mode = { 'n', 'x' }, desc = 'Visual Multi' },
      { '<C-Down>', mode = 'n', desc = 'VM Add Cursor Down' },
      { '<C-Up>', mode = 'n', desc = 'VM Add Cursor Up' },
    },
  },
}
