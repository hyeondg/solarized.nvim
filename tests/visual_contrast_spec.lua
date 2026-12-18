describe('Visual selection contrast', function()
  local solarized = require 'solarized'
  local get_hl = require('solarized.utils').nvim_get_hl
  local original_config
  local original_background

  local function luminance(hex)
    local function channel(index)
      local value = tonumber(hex:sub(index, index + 1), 16) / 255
      if value <= 0.04045 then
        return value / 12.92
      end
      return ((value + 0.055) / 1.055) ^ 2.4
    end
    return 0.2126 * channel(2) + 0.7152 * channel(4) + 0.0722 * channel(6)
  end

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
    for _, palette in ipairs { 'solarized', 'selenized' } do
      it(background .. ' ' .. palette, function()
        vim.o.background = background
        solarized.setup { palette = palette }
        vim.cmd.colorscheme 'solarized'

        local visual = get_hl 'Visual'
        local fg = luminance(visual.fg)
        local bg = luminance(visual.bg)
        local contrast = (math.max(fg, bg) + 0.05) / (math.min(fg, bg) + 0.05)
        assert.True(contrast >= 4.5)
        assert.are.same(visual, get_hl 'VisualNOS')
      end)
    end
  end
end)
