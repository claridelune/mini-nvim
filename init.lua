vim.pack.add {
	'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/wakatime/vim-wakatime',
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/sphamba/smear-cursor.nvim',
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
vim.opt.clipboard = "unnamedplus"

vim.o.tabstop = 2
vim.o.shiftwidth = 2

vim.o.background = "dark"
vim.cmd.colorscheme('habamax')

vim.cmd('syntax off')

require('oil').setup({
	skip_confim_for_simple_edits = true,
})

require('smear_cursor').setup({
	stiffness = 0.8,
	trailing_stiffness = 0.5,
	distance_stop_animating = 0.5,
})

-- keymaps
vim.keymap.set('n', '<leader>cf', ':Cfilter /\\c/')

-- vim.lsp.enable('basedpyright')

vim.api.nvim_create_autocmd('FileType', {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		local bufnr = args.buf

		vim.o.signcolumn = 'yes:1'

		if client:supports_method('textDocument/completion') then
			vim.o.complete = 'o,.,w,b,u'
			vim.o.completeopt = 'menu,menuone,popup,noinsert'
			vim.lsp.completion.enable(true, client.id, bufnr)
		end

		if client:supports_method('textDocument/formatting') then
			vim.api.nvim_create_autocmd('BufWritePre', {
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ bufnr = bufnr })
				end,
			})
		end
	end,
})
