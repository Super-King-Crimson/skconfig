local ensure_installed = {
	-- servers
	"lua-language-server",
	"luau-lsp",
	"rust-analyzer",
	"css-variables-language-server",
	"cssmodules-language-server",
	"css-lsp",
	"superhtml",
	"clangd",
	"typescript-language-server",
	"roslyn",
	"json-lsp",

	-- linters
	-- formatters
	-- debuggers
	"stylua",
}

local formatters_by_ft = {
	html = { "superhtml" },
	luau = { "stylua" },
	json = { "json-lsp" },
}

local no_format_on_save = {
	c = true,
	cpp = true,
	json = true,
	lua = true,
	luau = true,
}

return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>wf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "[W]rite buffer [F]ormatted",
			},
		},
		opts = {
			formatters_by_ft = formatters_by_ft,
			notify_on_error = false,

			format_on_save = function(bufnr)
				if no_format_on_save[vim.bo[bufnr].filetype] then
					return nil
				else
					return {
						timeout_ms = 500,
						lsp_format = "fallback",
					}
				end
			end,
		},
	},

	{
		"saghen/blink.cmp",
		version = '1.*',
		opts = {
			completion = {
				accept = { auto_brackets = { enabled = false } },
				menu = { auto_show = true },
				keyword = { range = "full", },
				documentation = {
					auto_show = false
				},
				trigger = {
					prefetch_on_insert = true,
					show_in_snippet = false,
					show_on_backspace_in_keyword = true,
					show_on_backspace_after_accept = true,
					show_on_keyword = true,
					show_on_trigger_character = true,
					show_on_blocked_trigger_characters = { ' ', '\n', '\t' },
				},
				list = {
					selection = {
						preselect = true,
						auto_insert = false,
					}
				},
			},

			cmdline = {
				completion = { menu = { auto_show = true }, },
				keymap = { preset = "inherit" },
			},

			snippets = { preset = "mini_snippets" },
			keymap = { preset = "default" },
			fuzzy = {
				frecency = {
					enabled = false
				},
				sorts = {
					"exact",
					"score",
				},
				implementation = "prefer_rust_with_warning"
			},
			appearance = { nerd_font_variant = 'mono' },

			sources = {
				default = { "lsp", "snippets", "buffer", "path" },
				providers = {
					lsp = {
						score_offset = 10,
					}
				}
			},
		},
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = {
			-- unobtrusive lsp notifications
			{ "j-hui/fidget.nvim", opts = {}, },
			"mason-org/mason.nvim",
		},

		config = function()
			require("mason").setup({
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry",
				},
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})

			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

			-- enable all lsp configs in lsp dir
			for file in vim.iter(vim.fn.glob(vim.fs.joinpath(vim.fn.stdpath("config"), "lsp", "*"), nil, true)) do
				vim.lsp.enable((vim.fn.fnamemodify(file, ":t:r")))
			end
		end,
	},

	-- C# specific lspconfig because its so stupid :sob:
	{
		"seblyng/roslyn.nvim",
		dependencies = {
			{ "khoido2003/roslyn-filewatch.nvim", opts = { preset = "unity" } },
		},

		opts = {
			lock_target = true,
			silent = true,

			choose_target = function(targets)
				if #targets == 1 then
					return targets[1]
				end
			end,
		},

		{
			"ray-x/lsp_signature.nvim",
			event = "InsertEnter",
			opts = {
				floating_window = false,
				bind = true,
				handler_opts = {
					border = "rounded"
				}
			},
		},
	},
}
