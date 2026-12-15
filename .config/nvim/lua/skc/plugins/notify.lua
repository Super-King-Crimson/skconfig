return {
	"rcarriga/nvim-notify",
	dependencies = { "mrded/nvim-lsp-notify", },
	config = function()
		require("notify").setup({
			background_colour = "#000000",
			fps = 30,
			icons = {
				DEBUG = "",
				ERROR = "",
				INFO = "",
				TRACE = "✎",
				WARN = ""
			},
			level = 0,
			stages = "slide",
			time_formats = {
				notification = "%T",
				notification_history = "%FT%T"
			},
			timeout = 100,
			top_down = false,
		})

		require('lsp-notify').setup({
			notify = require("notify")
		})

		vim.notify = require("notify")
	end
}
