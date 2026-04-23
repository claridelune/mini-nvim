vim.pack.add {
	'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/wakatime/vim-wakatime',
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/sphamba/smear-cursor.nvim',
	'https://github.com/claridelune/lune.nvim',
}

vim.g.mapleader = ' '

vim.cmd.packadd('nvim.difftool')
vim.cmd.packadd('nvim.undotree')
vim.cmd.packadd('cfilter')
vim.o.number = true
vim.o.relativenumber = true
vim.o.confirm = true
vim.o.ignorecase = true
vim.opt.wildoptions:append { 'fuzzy' }
vim.opt.path:append { '**' }
vim.o.completeopt = "menu,menuone,fuzzy,noinsert"
vim.o.swapfile = false
vim.o.linebreak = true
vim.o.termguicolors = true
vim.o.smoothscroll = true
vim.o.grepprg = 'rg --vimgrep --no-messages --smart-case'
vim.o.statusline = '[%n] %<%f %h%w%m%r%=%-14.(%l,%c%V%) %P'
vim.o.colorcolumn = '80'
vim.o.textwidth = 80

vim.o.tabstop = 2
vim.o.shiftwidth = 2

vim.o.background = "dark"
vim.cmd.colorscheme('default')

vim.cmd('syntax off')

require('oil').setup({
	skip_confim_for_simple_edits = true,
})

require('smear_cursor').setup({
	stiffness = 1.0,
	trailing_stiffness = 0.5,
	distance_stop_animating = 0.5,
})

-- keymaps
vim.keymap.set('n', '<leader>cf', ':Cfilter /\\c/')
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
-- Copy to OS clipboard.
vim.keymap.set('n', '<Leader>y', '"+y')
vim.keymap.set('v', '<Leader>y', '"+y')
vim.keymap.set('n', '<Leader>yy', '"+yy')

-- Copy all to OS clipboard
vim.keymap.set('n', '<Leader>+y', ':%y+<CR>')

-- Paste from OS clipboard
vim.keymap.set('n', '<Leader>p', '"+p')
vim.keymap.set('n', '<Leader>P', '"+P')
vim.keymap.set('v', '<Leader>p', '"+p')
vim.keymap.set('v', '<Leader>P', '"+P"`"`"')

-- Avoid accidental quit
vim.keymap.set('c', 'q', 'close', {noremap = true})

-- Highliting

vim.filetype.add({
	extension = {
		Rmd = "rmd",
		qmd = "qmd"
	}
})

vim.treesitter.language.register("markdown", "rmd")
vim.treesitter.language.register("markdown", "qmd")

vim.api.nvim_create_autocmd('FileType', {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- LSP

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		vim.wo.signcolumn = 'yes:1'
		if client:supports_method('textDocument/completion') then
			vim.o.complete = 'o,.,w,b,u'
			vim.o.completeopt = 'menu,menuone,popup,noinsert'
			vim.lsp.completion.enable(true, client.id, args.buf)
		end
	end
})
