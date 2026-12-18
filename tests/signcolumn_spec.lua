describe('Gutter backgrounds', function()
  local solarized = require 'solarized'
  local get_hl = require('solarized.utils').nvim_get_hl
  local original_config
  local original_background

  before_each(function()
    original_config = solarized.config
    original_background = vim.o.background
    solarized.config = vim.deepcopy(require 'solarized.config')
  end)

  after_each(function()
    solarized.config = original_config
    vim.o.background = original_background
  end)

  for _, background in ipairs { 'dark', 'light' } do
    for _, variant in ipairs { 'winter', 'spring', 'summer', 'autumn' } do
      for _, transparent in ipairs { false, true } do
        local name = background .. ' ' .. variant .. ' (transparent = ' .. tostring(transparent) .. ')'
        it(name, function()
          vim.o.background = background
          solarized.setup {
            palette = 'solarized',
            variant = variant,
            transparent = { enabled = transparent },
          }
          vim.cmd.colorscheme 'solarized'

          local gutter_groups = {
            'SignColumn',
            'CursorLineSign',
            'LineNr',
            'LineNrAbove',
            'LineNrBelow',
            'CursorLineNr',
            'FoldColumn',
            'CursorLineFold',
          }
          for _, group in ipairs(gutter_groups) do
            local hl = get_hl(group)
            assert.Nil(hl.bg)
            assert.truthy(hl.fg)
          end
          assert.True(get_hl('CursorLineNr').bold)

          for _, group in ipairs { 'DiagnosticSignError', 'GitSignsAdd', 'CocErrorSign' } do
            local hl = get_hl(group)
            assert.Nil(hl.bg)
            assert.truthy(hl.fg)
          end
        end)
      end
    end
  end
end)
