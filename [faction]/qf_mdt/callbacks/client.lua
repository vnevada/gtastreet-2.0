local RequestId = 0
local serverRequests = {}

local clientCallbacks = {}

---@param eventName string
---@param callback function
---@param ... any

CALLBACKLSPD = {}

CALLBACKLSPD.TriggerServerCustomCallback = function(eventName, callback, ...)
	serverRequests[RequestId] = callback

	TriggerServerEvent('qf_mdt/triggerServerCustomCallback', eventName, RequestId, GetInvokingResource() or "unknown", ...)

	RequestId = RequestId + 1
end

RegisterNetEvent('qf_mdt/serverCustomCallback', function(requestId, invoker, ...)
	if not serverRequests[requestId] then
		return
	end

	serverRequests[requestId](...)
	serverRequests[requestId] = nil
end)

---@param eventName string
---@param callback function
CALLBACKLSPD.RegisterClientCustomCallback = function(eventName, callback)
	clientCallbacks[eventName] = callback
end

RegisterNetEvent('qf_mdt/triggerClientCustomCallback', function(eventName, requestId, invoker, ...)
	if not clientCallbacks[eventName] then
		return
	end

	clientCallbacks[eventName](function(...)
		TriggerServerEvent('qf_mdt/clientCustomCallback', requestId, invoker, ...)
	end, ...)
end)

---@param name string
---@param cb function
---@param ...? any
CALLBACKLSPD.TriggerServerCallback = function(name, cb, ...)
	return CALLBACKLSPD.TriggerServerCustomCallback(name, cb, ...)
end