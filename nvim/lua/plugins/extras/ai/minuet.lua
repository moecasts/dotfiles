return {
  {
    'milanglacier/minuet-ai.nvim',
    event = 'InsertEnter',
    opts = {
      -- Gemini Flash-Lite via Google AI Studio. Set GEMINI_API_KEY:
      -- https://aistudio.google.com/apikey
      provider = 'gemini',
      n_completions = 1,
      request_timeout = 3,
      throttle = 1500,
      debounce = 400,
      notify = 'warn',
      cmp = { enable_auto_complete = false },
      blink = { enable_auto_complete = false },
      provider_options = {
        gemini = {
          -- gemini-2.0-flash was shut down; 3.5 Flash-Lite is the current
          -- low-latency free-tier option for inline completion.
          model = 'gemini-3.5-flash-lite',
          api_key = 'GEMINI_API_KEY',
          optional = {
            generationConfig = {
              maxOutputTokens = 256,
              thinkingConfig = {
                thinkingLevel = 'minimal',
              },
            },
          },
        },
      },
      virtualtext = {
        auto_trigger_ft = { '*' },
        keymap = {
          -- <Tab> is mapped below so it still indents when no suggestion is shown
          accept_line = '<A-l>',
          accept_word = '<A-w>',
          next = '<A-]>',
          prev = '<A-[>',
          dismiss = '<A-e>',
        },
      },
    },
    config = function(_, opts)
      require('minuet').setup(opts)

      -- FileType already fired for the current buffer when we lazy-load on InsertEnter
      vim.b.minuet_virtual_text_auto_trigger = true

      vim.keymap.set('i', '<Tab>', function()
        local action = require('minuet.virtualtext').action
        if action.is_visible() then
          action.accept()
          return ''
        end
        return vim.api.nvim_replace_termcodes('<Tab>', true, false, true)
      end, { expr = true, silent = true, desc = 'Accept Minuet suggestion or indent' })
    end,
  },
}
