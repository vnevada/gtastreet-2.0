local serverCallbacks = {}

local clientRequests = {}
local RequestId = 0

---@param eventName string
---@param callback function

CALLBACKLSPD = {}

CALLBACKLSPD.RegisterServerCustomCallback = function(eventName, callback)
	serverCallbacks[eventName] = callback
end

RegisterNetEvent('qf_mdt/triggerServerCustomCallback', function(eventName, requestId, invoker, ...)
	if not serverCallbacks[eventName] then
		return
	end

	local source = source

	serverCallbacks[eventName](source, function(...)
		TriggerClientEvent('qf_mdt/serverCustomCallback', source, requestId, invoker, ...)
	end, ...)
end)

---@param player number playerId
---@param eventName string
---@param callback function
---@param ... any
CALLBACKLSPD.TriggerClientCustomCallback = function(player, eventName, callback, ...)
	clientRequests[RequestId] = callback

	TriggerClientEvent('qf_mdt/triggerClientCustomCallback', player, eventName, RequestId, GetInvokingResource() or "unknown", ...)

	RequestId = RequestId + 1
end

RegisterNetEvent('qf_mdt/clientCustomCallback', function(requestId, invoker, ...)
	if not clientRequests[requestId] then
		return
	end

	clientRequests[requestId](...)
	clientRequests[requestId] = nil
end)

---@param name string
---@param data function
CALLBACKLSPD.RegisterServerCallback = function(name, data)
	return CALLBACKLSPD.RegisterServerCustomCallback(name, data)
end
