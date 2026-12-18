vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op()
	end,

	group = vim.api.nvim_create_augroup("SKC_HighlightOnYank", { clear = true })
})
