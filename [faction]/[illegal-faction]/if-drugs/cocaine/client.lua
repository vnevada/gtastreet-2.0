RegisterNetEvent('DrugCore:client:UseCocaine', function()
    local playerId = GetPlayerServerId(PlayerId())
    local addiction = GetPlayerAddiction(playerId)

    for i, effect in pairs(Config.DrugEffect['cocaine']) do
        if effect.level == addiction then
            LocalPlayer.state:set('UsingCocaine', effect.sec, true)
            LocalPlayer.state:set('reduceDamage', effect.reduceDamage, true)
        end
    end

    SetPlayerUsed(1)
    -- TriggerEvent('vDrug:client:SetDrugEffect')

    local Stack = 0
    SetGameplayCamShakeAmplitude(100)

    while LocalPlayer.state.UsingCocaine > 0 do
        local Sleep = 5000
        TriggerScreenblurFadeIn(3000)
        Wait(3000)
        TriggerScreenblurFadeOut(1000)
        Wait(1000)

        

        -- if Stack < 1000 then
        --     Stack += 1
        -- else
        --     Sleep = 2000
        -- end
        Citizen.Wait(Sleep)
    end
    TriggerScreenblurFadeOut(1000)
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)

        if LocalPlayer.state.UsingCocaine ~= nil and LocalPlayer.state.UsingCocaine > 0 then
            local useTime = LocalPlayer.state.UsingCocaine
            LocalPlayer.state:set('UsingCocaine', useTime - 1, true)
        else
            if LocalPlayer.state.reduceDamage ~= nil and LocalPlayer.state.reduceDamage > 0 then
                LocalPlayer.state:set('reduceDamage', 0, true)
            end
        end
    end
end)
exports('cocaine', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('DrugCore:client:UseCocaine')
		end
	end)
end)