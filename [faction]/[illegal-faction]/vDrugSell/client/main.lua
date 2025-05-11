Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        if LocalPlayer.state.ToggleDrugSell == 1 and GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
            -- local citizenCoords = GetOffsetFromEntityInWorldCoords(v.ped, 0.0, 0.0, 1.05)
            -- -- Draw3DText(citizenCoords, 0.25, ('Citizen #%d'):format(v.ped))
            Sleep = 1000

            local interact = false

            local entity = lib.getNearbyPeds(GetEntityCoords(PlayerPedId()), 5)
            for i, v in pairs(entity) do
                if not interact and not IsEntityDead(v.ped) and CheckModel(v.ped) and GetPedType(v.ped) ~= 28 and GetVehiclePedIsIn(v.ped, false) == 0 and not Entity(v.ped).state.DrugSelled and not Entity(v.ped).state.DrugInteract then
                    if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(v.ped)) < 2.0 then
                        Client.Function.Draw3DText('<font face="Roboto">Bấm ~b~[E]~w~ để tương tác</font>', GetEntityCoords(v.ped))
                        Sleep = 1
                        if IsControlPressed(0, 38) then
                            StartInteraction(v.ped)
                            interact = true
                            Wait(2000)
                            Sleep = 4000
                        end
                    end
                end
                    
            end
        end
        Citizen.Wait(Sleep)
    end
end)

StartInteraction = function(entity)
    
    Entity(entity).state:set('DrugInteract', true, true)
    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(ped), GetEntityCoords(PlayerPedId()))

    TaskLookAtEntity(entity, PlayerPedId(), 5500.0, 2048, 3)
    TaskTurnPedToFaceEntity(entity, PlayerPedId(), 5500)
    TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    SetPedKeepTask(entity, false)
    SetEntityAsNoLongerNeeded(entity)

    local options = {
        {
            key = 'B',
            label = 'Hỏi về Black Market',
            reaction = 'GENERIC_SHOCKED_HIGH',
            selected = function(data)
                exports['envi-interact']:CloseMenu(data.menuID)
                SelectBlackMarket(entity)
            end
        }
    }

    local Zone = IsPlayerInZone()
    if Zone and not Entity(entity).state.DrugSelled then
        if GetZoneLimit(Zone) > 0 then
            table.insert(options, {
                key = 'G',
                label = 'Giao dịch',
                reaction = 'CHAT_STATE',
                selected = function(data) 
                    exports['envi-interact']:CloseMenu(data.menuID)  
                    SelectTrade(entity)
                end,
            })
        end
    end

    exports['envi-interact']:PedInteraction(entity, {
        title = 'Citizen Talking...',
        speech = Config.Speech['first_interact'][math.random(#Config.Speech['first_interact'])],
        menuID = 'drugsell_firstinteract',
        position = 'center',
        greeting = 'GENERIC_HI',
        focusCam = false,
        options = options
    })
end