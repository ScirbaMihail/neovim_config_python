-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Tab indenation for files
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "html", "css", "lua" },
	callback = function()
		vim.opt.tabstop = 2
		vim.opt.shiftwidth = 2
		vim.opt.expandtab = true
		vim.opt.softtabstop = 2
		vim.opt.smartindent = true
	end,
})
