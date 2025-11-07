local status, lualine = pcall(require, 'lualine')
if (not status) then return end

lualine.setup {
  options = {
    theme = 'solarized',
    icons_enabled = true,
    disabled_filetypes = { 'NvimTree', 'vim' }
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {},
    lualine_c = {'filename'},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {'filetype'}
  },
  tabline = {},
  extensions = {}
}
