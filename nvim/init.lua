require('autocompletion')

-- general options
vim.o.number = true -- line number
vim.o.relativenumber = true -- relative line number
vim.o.swapfile = false -- deactivate temprary swap file
vim.o.wrap = false -- deactivate line wrapping
vim.o.scrolloff = 8 -- line after and beafore cursos
vim.o.termguicolors = true --color fix
vim.o.tabstop = 4 -- indentation
vim.o.autoindent = true -- auto indetantion
vim.o.shiftwidth = 4
vim.o.smartindent = true
vim.o.cmdheight = 1
vim.o.laststatus = 3
vim.o.undofile = true
vim.o.cmdheight = 0
vim.g.netrw_banner = 0
vim.o.autocomplete = true
vim.o.winborder = 'single'
vim.o.pumborder = 'single'



-- plugin management
vim.pack.add {
	'https://github.com/nvim-mini/mini.icons', -- icons
	'https://github.com/neovim/nvim-lspconfig', -- official lsp plugin
	'https://github.com/vague-theme/vague.nvim', -- colorscheme
	'https://github.com/nvim-lualine/lualine.nvim', -- bar
	'https://github.com/nvim-mini/mini.pick', -- fzf/file switcher
	'https://github.com/lukas-reineke/indent-blankline.nvim', -- indent line
	'https://github.com/catgoose/nvim-colorizer.lua', -- colorizer
}

vim.cmd('colorscheme vague')

require('lualine').setup()
require('mini.pick').setup()
require('mini.icons').setup()
require('ibl').setup()
require('colorizer').setup()

-- lsp setup
vim.lsp.enable('clangd')
vim.lsp.enable('pylsp')
vim.lsp.enable('marksman')
vim.lsp.enable('tinymist')

--require("nvim-treesitter").install({
--    "lua",
--    "vim",
--    "vimdoc",
--    "bash",
--    "json",
--    "python",
--    "javascript",
--    "typescript",
--    "html",
--    "css",
--	"typst",
--	"c",
--})

-- diagnotic
vim.diagnostic.config({
	virtual_text = true,
	virtual_lines = true
})

-- keymaps
vim.keymap.set('n', 'Q', '<cmd>Pick files<CR>')
vim.keymap.set('n', 'W', '<cmd>lua vim.diagnostic.open_float()<CR>')
vim.keymap.set('i', '<C-j>', function() 
	vim.lsp.completion.get()
end)
