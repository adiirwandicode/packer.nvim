local status, nvim_lsp = pcall(require, 'lspconfig')
if (not status) then return end

-- Formatting
local on_attach = function(client, bufnr)
  if client.server_capabilities.documentFormattingProvider then
    vim.api.nvim_command [[augroup Format]]
    vim.api.nvim_command [[autocmd! * <buffer>]]
    vim.api.nvim_command [[autocmd BufWritePre <buffer> lua vim.lsp.buf.format()]]
    vim.api.nvim_command [[augroup END]]
  end
end

-- enable html
vim.lsp.config('html', {
  on_attach = on_attach
})
vim.lsp.enable('html')

-- enable cssls
vim.lsp.config('cssls', {
  on_attach = on_attach,
})

-- enable ts_ls
vim.lsp.config('ts_ls', {
  on_attach = on_attach
})
vim.lsp.enable('ts_ls')

-- enable lua_ls
vim.lsp.config('lua_ls', {
  on_attach = on_attach
})
vim.lsp.enable('lua_ls')

-- enable pyright
vim.lsp.config('pyright', {
  on_attach = on_attach,
})
vim.lsp.enable('pyright')
