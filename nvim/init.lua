---------------------------------------
-- Plugins
---------------------------------------

vim.pack.add({
	{ src = "https://github.com/bluz71/vim-moonfly-colors", name = "moonfly" },
	{ src = "https://github.com/folke/tokyonight.nvim" },
	{ src = "https://github.com/junegunn/seoul256.vim" },
	{ src = "https://github.com/yorik1984/newpaper.nvim" },
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
})


---------------------------------------
-- Bindings
---------------------------------------




---------------------------------------
-- Text/code
---------------------------------------

vim.opt.number = true
vim.opt.cursorline = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.scrolloff = 8
vim.opt.clipboard = "unnamedplus"
-- vim.cmd("set clipboard+=unamed")
vim.opt.linebreak = true
vim.opt.signcolumn = "yes"
vim.o.winborder = "rounded"

vim.opt.autocomplete = false
vim.opt.complete:append("o")
vim.opt.completeopt = { "menu", "menuone", "noinsert", "popup" }
vim.opt.pumheight = 10

---------------------------------------
-- Style
---------------------------------------

if vim.o.background == "dark" then
	vim.cmd [[colorscheme moonfly]]
	vim.g.moonflyCursorColor = false
elseif vim.o.background == "light" then
	require("newpaper").setup({ style = "light" })
	vim.cmd [[colorscheme newpaper]]
end
--vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

---------------------------------------
-- LSP
---------------------------------------

vim.lsp.enable({"clangd", "rust_analyzer", "lua_ls", "markdown_oxide",  "ts_ls", "typst_lsp", "zls"})

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('UserLspConfig', {}),
	callback = function(ev)
			local opts = { buffer = ev.buf }
		vim.keymap.set({'n', 'i'}, '<C-.>',     vim.diagnostic.open_float, opts)
		vim.keymap.set({'n', 'i'}, '<C-Space>', vim.lsp.completion.get, opts)
		vim.keymap.set({'n', 'i'}, '<C-k>',     vim.lsp.buf.hover, opts)
		--vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
		vim.keymap.set('n', '<leader>r', vim.lsp.buf.rename, opts)
		--vim.keymap.set({ 'n', 'v' }, '<leader>a', vim.lsp.buf.code_action, opts)
		vim.keymap.set('n',        'gr',        vim.lsp.buf.references, opts)
		vim.keymap.set('n',        'gd',        vim.lsp.buf.definition, opts)

		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if client:supports_method('textDocument/completion') then
			--[[
			vim.lsp.completion.enable(true, client.id, args.buf, {
				autotrigger = false,
			})
			vim.api.nvim_create_autocmd("InsertCharPre", {
				buffer = args.buf,
				callback = function()
					if vim.v.char ~= ' ' then vim.lsp.completion.get() end
				end
			})
			]]
			vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = true})
		end
		if client:supports_method('textDocument/definition') then
			-- vim.lsp.buf.definition({ loclist = true })
		end
	end,
})

vim.diagnostic.config({
	virtual_text = true,
	virtual_lines = false,
	underline = true,
	update_in_insert = true,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
})
