describe('Solarized Light enhanced contrast', function()
  local get_hl = require('solarized.utils').nvim_get_hl

  before_each(function()
    vim.o.termguicolors = true
    vim.o.background = 'light'
    require('solarized').setup {
      palette = 'solarized',
      transparent = { enabled = false },
      variant = 'winter',
      styles = { enabled = true },
    }
    vim.cmd.colorscheme 'solarized'
  end)

  it('applies the light editor foreground and background', function()
    local normal = get_hl 'Normal'
    assert.equal('#465B65', normal.fg)
    assert.equal('#FDF6E3', normal.bg)
  end)

  it('uses the enhanced syntax colors and selection', function()
    assert.equal('#176DA3', (get_hl 'Function').fg)
    assert.equal('#168078', (get_hl 'String').fg)
    assert.equal('#587D28', (get_hl 'Statement').fg)
    assert.equal('#DEDFCE', (get_hl 'Visual').bg)
  end)

  it('synchronizes the 16 embedded terminal colors with Kitty', function()
    local expected = {
      '#354b54', '#b83e36', '#587d28', '#a07816',
      '#176da3', '#94559e', '#168078', '#657b83',
      '#87938f', '#d14b40', '#719b36', '#b58b20',
      '#268bd2', '#b46bb0', '#249c91', '#93a1a1',
    }
    for i, hex in ipairs(expected) do
      assert.equal(hex, vim.g['terminal_color_' .. i - 1])
    end
  end)
end)
