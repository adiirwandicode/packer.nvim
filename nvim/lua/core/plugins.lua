local status, packer = pcall(require, 'packer')
if (not status) then return end

vim.cmd [[packadd packer.nvim]]

packer.startup(function(use)
  -- core
  use 'wbthomason/packer.nvim' -- default plugin
  use 'nvim-lua/plenary.nvim'  -- utility

  -- ui
  use 'craftzdog/solarized-osaka.nvim'  -- color scheme
  use 'nvim-lualine/lualine.nvim'       -- lualine
  use 'akinsho/bufferline.nvim'         -- bufferline
  use 'onsails/lspkind.nvim'            -- vscode like pictogram
  use 'nvim-treesitter/nvim-treesitter' -- syntax highlight
  use 'nvim-tree/nvim-web-devicons'     -- file icons

  -- autocomplete & lsp
  use 'williamboman/mason.nvim'
  use 'williamboman/mason-lspconfig.nvim'
  use 'neovim/nvim-lspconfig'        -- lsp configure
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-nvim-lsp'         -- autocomplete source for lsp
  use 'hrsh7th/cmp-buffer'           -- autocomplete source from buffer
  use 'L3MON4D3/LuaSnip'             -- snippet engine
  use 'saadparwaiz1/cmp_luasnip'     -- integrate luasnip to cmp
  use 'rafamadriz/friendly-snippets' -- alredy snippet

  -- utility
  use 'windwp/nvim-autopairs'                      -- autopairing
  use 'nvim-telescope/telescope.nvim'              -- live grep
  use 'nvim-telescope/telescope-file-browser.nvim' -- browser file
end)
