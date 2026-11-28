return {
  'romgrk/barbar.nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  init = function()
    vim.g.barbar_auto_setup = false
  end,
  opts = {
    animation = false,
    auto_hide = false,
    minimum_padding = 1,
    maximum_padding = 1,
    icons = {
      button = false,
      separator_at_end = false,
    },
  },
  config = function(_, opts)
    require('barbar').setup(opts)

    local map = vim.keymap.set
    local map_opts = { noremap = true, silent = true }

    map('n', '<Tab>', '<Cmd>BufferNext<CR>', map_opts)
    map('n', '<S-Tab>', '<Cmd>BufferPrevious<CR>', map_opts)

    local active_bg = '#484C58'

    local function style_barbar()
      for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
        if name:match('^Buffer') then
          local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
          hl.bg = name:match('^BufferCurrent') and active_bg or 'NONE'
          hl.ctermbg = nil
          vim.api.nvim_set_hl(0, name, hl)
        end
      end
    end

    vim.api.nvim_create_autocmd('ColorScheme', {
      group = vim.api.nvim_create_augroup('BarbarStyle', { clear = true }),
      callback = function()
        vim.schedule(style_barbar)
      end,
    })

    style_barbar()
  end,
}
