-- Neovim configuration in Lua

-- Set leader key
vim.g.mapleader = " "

-- Basic settings
vim.o.number = true          -- Show line numbers
vim.o.relativenumber = true  -- Show relative line numbers
vim.o.expandtab = true       -- Use spaces instead of tabs
vim.o.shiftwidth = 4         -- Number of spaces to use for each step of (auto)indent
vim.o.tabstop = 4            -- Number of spaces that a <Tab> counts for
vim.o.smartindent = true      -- Smart indentation
vim.o.wrap = false           -- Disable line wrapping
vim.o.hlsearch = true        -- Highlight search results
vim.o.incsearch = true       -- Incremental search
vim.o.termguicolors = true   -- Enable 24-bit RGB colors

-- Key mappings
vim.api.nvim_set_keymap('n', '<leader>ff', ':Telescope find_files<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>fg', ':Telescope live_grep<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>fb', ':Telescope buffers<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>fh', ':Telescope help_tags<CR>', { noremap = true, silent = true })

-- Plugins (using packer.nvim)
require('packer').startup(function()
    use 'wbthomason/packer.nvim'  -- Package manager
    use 'nvim-telescope/telescope.nvim'  -- Fuzzy finder
    use 'nvim-treesitter/nvim-treesitter'  -- Syntax highlighting
    use 'hrsh7th/nvim-cmp'  -- Autocompletion
    use 'hrsh7th/cmp-nvim-lsp'  -- LSP completion
    use 'neovim/nvim-lspconfig'  -- LSP configurations
end)

-- LSP settings
local lspconfig = require('lspconfig')
lspconfig.pyright.setup{}  -- Python LSP
lspconfig.tsserver.setup{}  -- TypeScript LSP

-- Additional settings can be added here as needed.