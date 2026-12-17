-- Fuzzy Finder (files, lsp, etc)
return {
	"nvim-telescope/telescope.nvim",
	event = "VimEnter",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ -- If encountering errors, see telescope-fzf-native README for installation instructions
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
		{ "nvim-telescope/telescope-ui-select.nvim" },
		{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
	},
	config = function()
		require("telescope").setup({
			extensions = {
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
			},
			defaults = {
				scroll_strategy = "limit",
				path_display = { truncate = 2, },

				-- edit in plugins/init.lua
				file_ignore_patterns = _G.IGNORE_FILES,
				mappings = {
					i = {
						["<C-h>"] = function()
							vim.api.nvim_input("<C-w>")
						end,
						["<C-BS>"] = function()
							vim.api.nvim_input("<C-w>")
						end,
					},
				},
			},
		})

		pcall(require("telescope").load_extension, "fzf")
		pcall(require("telescope").load_extension, "ui-select")

		-- See `:help telescope.builtin`
		local builtin = require("telescope.builtin")
		local utils = require("telescope.utils")

		local function searchBufferDirectory()
			builtin.find_files({
				cwd = utils.buffer_dir(),
				prompt_title = "Find files in buffer directory",
				hidden = true,
			})
		end

		local function grepCurrBuf()
			builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
				winblend = 10,
				previewer = false,
			}))
		end

		vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
		vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })

		vim.keymap.set("n", "<leader>sf", function()
			builtin.find_files({ hidden = true, no_ignore = true, })
		end, { desc = "[S]earch [F]iles" })

		vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep in cwd" })
		vim.keymap.set("n", "<leader>sp", builtin.git_files, { desc = "[S]earch [P]roject files" })
		vim.keymap.set("n", "<leader>ss", searchBufferDirectory, { desc = "[S]earch in current [B]uffer directory" })
		vim.keymap.set("n", "<leader>/", grepCurrBuf, { desc = "[/] Fuzzily search in current buffer" })
		vim.keymap.set("n", "<leader>S", builtin.resume, { desc = "Resume previous telescope search" })
	end,
}







