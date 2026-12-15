local Logger = {}

local silent = true
local debugMode = false

function Logger.logMsg(msg, logLevel)
	if silent then
		return
	end

	vim.notify(msg, logLevel or vim.log.levels.INFO)
end

function Logger.logDebug(debugMsg, logLevel)
	if debugMode then
		Logger.logMsg("DEBUG: " .. debugMsg, logLevel)
	end
end

return Logger
