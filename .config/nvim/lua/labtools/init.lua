local LabTools = {}

local silent = true
local debugMode = false

function LabTools.logMsg(msg, logLevel)
	if silent then
		return
	end

	vim.notify(msg, logLevel or vim.log.levels.INFO)
end

function LabTools.logDebug(debugMsg, logLevel)
	if debugMode then
		LabTools.logMsg("DEBUG: " .. debugMsg, logLevel)
	end
end

function LabTools.is_nvim_root(_, path)
	return vim.fn.isdirectory(path) == 1 and vim.fn.fnamemodify(path, ":t") == "lua"
end

function LabTools.path_to_nvim_require(path, root)
	-- root folder is always called lua, we need to go there to construct our path
	if not root then
		root = vim.fs.root(path, LabTools.is_nvim_root)
		if not root then return end
	end

	-- get this to chop the matching parts so all that's left is the relative path from the root
	local chop_index = #root + 2

	-- cut off extension and convert to local path
	local relPath = string.sub(vim.fn.fnamemodify(path, ":r"), chop_index)

	-- don't forget to see if there's an init.lua
	-- luckily we can just cut it off and call require bc it already checks for that
	if vim.fn.fnamemodify(relPath, ":t") == "init" then
		relPath = vim.fn.fnamemodify(relPath, ":h")
	end

	-- nvim path requires dots, no slashes allowed
	return string.gsub(relPath, "/", ".")
end

function LabTools.require_dir(path, recursive)
	local modules = {}

	local root = vim.fs.root(path, LabTools.is_nvim_root)
	local paths = vim.fn.glob(vim.fs.joinpath(path, "*"), false, true)

	for p in vim.iter(paths) do
		local req_path = LabTools.path_to_nvim_require(p, root)
		assert(req_path)

		if vim.fn.isdirectory(p) == 1 and recursive then
			modules[req_path] = LabTools.require_dir(p)
		else
			local success, module = pcall(function()
				return require(req_path)
			end)

			if not success then
				vim.notify(string.format("Failed to require %s", p), vim.log.levels.ERROR)
				vim.notify(module, vim.log.levels.ERROR)
			else
				modules[req_path] = module
			end
		end
	end

	return modules
end

function LabTools.arrFind(haystack, needle)
	for i, hay in ipairs(haystack) do
		if hay == needle then return i end
	end

	return nil
end

-- checks nil, "", and {}
function LabTools.isEmpty(value)
	if type(value) == "table" then
		return next(value) == nil
	end

	return value == nil or value == ""
end

function LabTools.trim(s)
	return string.match(s, "^%s*(.-)%s*$")
end

function LabTools.tableContains(tab, val)
	for _, value in ipairs(tab) do
		if value == val then
			return true
		end
	end

	return false
end

local pickers
local finders
local conf
local actions

local action_state
vim.api.nvim_create_autocmd("User", {
	pattern = "LazyLoad",
	callback = function(event)
		if event.data == "telescope.nvim" then
			pickers = require("telescope.pickers")
			finders = require("telescope.finders")
			conf = require("telescope.config").values
			actions = require("telescope.actions")
			action_state = require("telescope.actions.state")
		end
	end,
})

function LabTools.fuzzyFindPrompt(items, wintitle, callback)
	if #items == 0 then
		LabTools.logMsg("No elements found.", vim.log.levels.ERROR)
		return false
	end

	if not pickers then
		vim.notify("You must have telescope installed to fuzzy find.", vim.log.levels.ERROR)
		return false
	end

	LabTools.logDebug("options: " .. table.concat(items, " | "), vim.log.levels.INFO)

	local opts = {
		prompt_title = wintitle,
		finder = finders.new_table({
			results = items,
		}),
		sorter = conf.generic_sorter({}),
		attach_mappings = function(prompt_bufnr, _)
			actions.select_default:replace(function()
				actions.close(prompt_bufnr)
				local selection = action_state.get_selected_entry()

				if selection then
					callback(items[selection.index])
				end
			end)

			return true
		end,
	}

	pickers.new({}, opts):find()
	return true
end

return LabTools
