return {
	"rcarriga/nvim-notify",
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
			render = "minimal",
			stages = "slide",
			time_formats = {
				notification = "%t",
				notification_history = "%FT%T"
			},
			timeout = 100,
			top_down = false,
		})

		vim.notify = require("notify")
	end
}
