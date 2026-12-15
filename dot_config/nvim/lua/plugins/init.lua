vim.pack.add({
    { src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
    { src = 'https://github.com/folke/snacks.nvim' },
    { src = 'https://github.com/folke/which-key.nvim' },
    { src = 'https://github.com/kylechui/nvim-surround' },
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/mfussenegger/nvim-lint' },
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/nvim-mini/mini.ai' },
    { src = 'https://github.com/nvim-mini/mini.diff' },
    { src = 'https://github.com/nvim-mini/mini.icons' },
    { src = 'https://github.com/nvim-mini/mini.pairs' },
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
    { src = 'https://github.com/pablopunk/pi.nvim' },
    { src = 'https://github.com/saghen/blink.cmp' },
    { src = 'https://github.com/stevearc/conform.nvim' },
    { src = 'https://github.com/stevearc/oil.nvim' },
    { src = 'https://github.com/uga-rosa/translate.nvim' },
}, { load = true, confirm = false })

require('mini.icons').setup {}

-- Snacks
require('snacks').setup(require 'plugins.snacks')

-- LSP and Tooling
require('mason').setup {}
require('mason-lspconfig').setup {}
require('mason-tool-installer').setup(require 'plugins.mason-tool-installer')

-- Treesitter
if require('utils.treesitter').can_install_parsers() then
    require('nvim-treesitter').install(require 'plugins.nvim-treesitter')
end

-- Formatting
require('conform').setup(require 'plugins.conform')

-- Linting
require('lint').linters_by_ft = require 'plugins.nvim-lint'

-- Completion
require('blink.cmp').setup(require 'plugins.blink-cmp')

-- Other Plugins
require('mini.ai').setup(require 'plugins.mini-ai')
require('mini.diff').setup(require 'plugins.mini-diff')
require('mini.pairs').setup {}
require('nvim-surround').setup {}
require('oil').setup {}
require('pi').setup {}
require('translate').setup(require 'plugins.translate')
require('which-key').setup(require 'plugins.which-key')
