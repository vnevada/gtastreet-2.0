RegisterNetEvent('DrugCore:client:UseHeroine', function()
    local playerId = GetPlayerServerId(PlayerId())
    local addiction = GetPlayerAddiction(playerId)

    for i, effect in pairs(Config.DrugEffect['heroine']) do
        if effect.level == addiction then
            LocalPlayer.state:set('UsingHeroine', effect.sec, true)
            print(effect.sec)
        end
    end

    SetPlayerUsed(1)
    SetDrugEffect()
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if LocalPlayer.state.UsingHeroine ~= nil and LocalPlayer.state.UsingHeroine > 0 then
            local useTime = LocalPlayer.state.UsingHeroine
            LocalPlayer.state:set('UsingHeroine', useTime - 1, true)
        end
    end
end)


exports('heroine', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('DrugCore:client:UseHeroine')
		end
	end)
end)


-- RegisterCommand('rsheroine', function()
--     LocalPlayer.state:set('UsingHeroine', 0, true)
--     LocalPlayer.state:set('Hunger', 0, true)
--     LocalPlayer.state:set('Thirst', 0, true)
-- end)