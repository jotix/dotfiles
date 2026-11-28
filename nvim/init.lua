-- ~/.config/init.lua

-------------------------------------------------------------------------------
--- EDITOR CONFIG
-------------------------------------------------------------------------------
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
--vim.opt.smartindent = true

vim.opt.wrap = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.cache/nvim/undodir"
vim.opt.undofile = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"
--- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.incsearch = true

--- line shape cursor in edit mode
vim.opt.guicursor:append("i:ver25")

--- autocompletion
vim.o.autocomplete = true

--vim.cmd[[colorscheme catppuccin]]

--- use system clipboard
--vim.opt.clipboard:append("unnamedplus")

--- show invisible characters
vim.opt.listchars = { tab = '» ', trail = '•', eol = '⏎' }
vim.opt.list = true

vim.lsp.config['nushell'] = { cmd = { 'nu', '--lsp' }, filetypes = { 'nu' }, root_markers = { '.git' }, } vim.lsp.enable('nushell')

--------------------------------------------------------------------------------
--- KEYBINDINGS
--------------------------------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set("n", "<leader>sv", "<cmd>source $MYVIMRC<cr>", { desc = "Reload config" })

vim.keymap.set("n", "<leader>e", vim.cmd.Ex, {desc = "File explorer"})

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {desc = "Move selection up"})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {desc = "Move selection down"})

vim.keymap.set("n", "<leader>y", "\"+y", {desc = "Yanks clipboard before cursor"})
vim.keymap.set("v", "<leader>y", "\"+y", {desc = "Yanks clipboard before selection"})
vim.keymap.set("n", "<leader>Y", "\"+Y", {desc = "Yanks clipboard after cursor"})

--- next buffer
vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" } )
--- previous buffer
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" } )
--- delete buffer
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" } )
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Sabe buffer" } )

---- lua interpreter
vim.keymap.set("n", "<leader><leader>x", "<cmd>source %<CR>", {desc = "Execute the current buffer in lua."})
vim.keymap.set("n", "<leader>x", ":.lua<CR>", {desc = "Execute the current line in lua"})
vim.keymap.set("v", "<leader>x", ":lua<CR>", {desc = "Execute the selection in lua"})

---- open nvim config folder
local nvim_config_folder = "/home/jotix/Projects/arch-config/.config/nvim"
vim.keymap.set("n", "<leader>c", ":edit " .. nvim_config_folder .. "/init.lua<CR>" , {desc = "Edit neovim config file"})

vim.keymap.set("n", "<leader>d", "0Vyp", {desc = "duplicate current line"})

--- column limit
vim.keymap.set("n", "<leader>1", function() vim.opt.colorcolumn = "16" end, { desc = "Set the 16 column limit" })
vim.keymap.set("n", "<leader>3", function() vim.opt.colorcolumn = "32" end, { desc = "Set the 16 column limit" })
vim.keymap.set("n", "<leader>8", function() vim.opt.colorcolumn = "80" end, { desc = "Set the 80 column limit" })

--- terminal
vim.keymap.set("n", "<leader>t", function()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.api.nvim_win_set_height(0,15)
end)

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true, silent = true })

-------------------------------------------------------------------------------
--- PLUGINS
-------------------------------------------------------------------------------
vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/folke/which-key.nvim",
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  "https://github.com/folke/tokyonight.nvim",
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-lualine/lualine.nvim'
})

--- lsp
vim.lsp.config('lua_ls',
  { settings = {
    Lua = {
      diagnostics = {
        --disable = { 'undefined-global' },
        globals = {
          'vim',
          'hl'
        },
      },
    },
  }
})
vim.lsp.enable('lua_ls')
vim.lsp.enable('racket_langserver')

--- which key
require("which-key").setup({
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
})
vim.keymap.set("n", "<leader>?", function()
  require("which-key").show({ global = false })
end,
{ desc = "Buffer Local Keymaps (which-key)" })

---- telescope
local builtin = require('telescope.builtin')
require('telescope').setup({
  defaults = {
    initial_mode = "normal",
    -- Your other default configurations...
  },
})

vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- theme
vim.cmd[[colorscheme tokyonight-night]]

-- lualine
require('lualine').setup({
  options = { theme = 'tomorrow_night' }
})
