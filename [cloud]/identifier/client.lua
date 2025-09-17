RegisterCommand("getid", function()
    TriggerServerEvent("identifier:getIdentifiers")
end)

RegisterNetEvent("identifier:receiveIdentifiers")
AddEventHandler("identifier:receiveIdentifiers", function(license, discord)
    TriggerEvent('chat:addMessage', {
		multiline = true,
		args = {"System", "Your identifier " ..license.. ' discord ' ..discord}
	})
end)
