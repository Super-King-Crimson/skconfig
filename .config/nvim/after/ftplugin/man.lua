-- Make q not auto close the man window
vim.schedule(function()
	pcall(function()
		vim.keymap.del("", "q", { buf = 0, })
	end)
end)
