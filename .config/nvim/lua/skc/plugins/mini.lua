-- Collection of various small independent plugins/modules
local labtools = require("labtools")

return {
	"nvim-mini/mini.nvim",
	version = false,
	config = function()
		require("mini.ai").setup({ n_lines = 500 })
		require("mini.comment").setup()

		-- mini extensions
		labtools.require_dir(vim.fs.joinpath(vim.fn.stdpath("config"), "lua", "skc", "plugins", "miniconfig"))

		local MiniSurround = require("mini.surround")
		MiniSurround.setup({
			mappings = {
				add = "S",
				highlight = "",
			}
		})
	end,
}
