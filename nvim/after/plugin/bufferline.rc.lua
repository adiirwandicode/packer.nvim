local status, bufferline = pcall(require, 'bufferline')
if (not status) then return end

bufferline.setup {
  options = {
    mode = 'tabs',
    sparator_style = 'slant',
    always_show_bufferline = false,
    show_bufferline_close_icon = false,
    color_icons = true,
  },
  highlights = {
    separator = {
      fg = '#073642',
      bg = '#002b36'
    },
    separator_selected = {
      fg = '#655b83',
      bg = '#002b36',
    },
    buffer_selected = {
      fg = '#fdf6e3',
      gui = 'bold'
    },
    fill = {
      bg = '#073642'
    },
  }
}

vim.api.nvim_set_keymap("n", "<Tab>", '<cmd>BufferLineCycleNext<cr>', {})
vim.api.nvim_set_keymap("n", "<s-Tab>", '<cmd>BufferLineCyclePrev<cr>', {})
