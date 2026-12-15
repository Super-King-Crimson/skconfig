local labtools = require("labtools")

-- omg profiles
local profile_path = vim.fs.joinpath(vim.fn.stdpath("config"), "lua", "skc")

-- make sure to load plugins first
require(labtools.path_to_nvim_require(vim.fs.joinpath(profile_path, "plugins")))

-- now everything else
for path in vim.iter(vim.fn.glob(vim.fs.joinpath(profile_path, "*"), false, true)) do
	if vim.fn.fnamemodify(path, ":t") ~= "plugins" then
		if vim.fn.isdirectory(path) == 1 then
			labtools.require_dir(path, true)
		else
			require(labtools.path_to_nvim_require(path))
		end
	end
end

-- theme
vim.g.moonflyTransparent = true
vim.g.moonflyWinSeparator = 0
vim.cmd.colorscheme("moonfly")
