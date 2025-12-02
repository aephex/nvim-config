vim.pack.add {
  {
    src = 'https://github.com/folke/tokyonight.nvim',
    version = vim.version.range('^4'),
  }
}

require('tokyonight').setup {
  --- @usage storm, moon, night, day
  style = "moon",
  transparent = true,
  styles = {
    sidebars = "transparent",
    floats = "transparent",
  },
  on_highlights = function(hl, c)
    hl.WinSeparator = {
      fg = c.bg_highlight
    }
  end,
  sidebars = { "qf", "terminal", },
}

vim.cmd.colorscheme('tokyonight')
vim.o.winborder = "rounded"
