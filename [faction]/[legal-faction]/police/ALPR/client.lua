local ALPR = {}

function ALPR:draw2d_Title(x, y, r, g, b, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.8, 0.8)
	SetTextColour(r, g, b, 255)
	SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

function ALPR:draw2d_Text(x, y, r, g, b, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(r, g, b, 255)
	SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

function GetVehicleInDirection()
    local playerPed = ESX.PlayerData.ped
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 23.0, 0.0)
    local rayHandle = StartExpensiveSynchronousShapeTestLosProbe(playerCoords, inDirection, 10, playerPed, 0)
    local _, hit, _, _, entityHit = GetShapeTestResult(rayHandle)

    if hit == 1 and GetEntityType(entityHit) == 2 then
        local entityCoords = GetEntityCoords(entityHit)
        return entityHit, entityCoords
    end
end

Citizen.CreateThread(function() 
    while true do
        local Sleep = 2000
        if LocalPlayer.state.factionCategory == 'police' and IsPedInAnyVehicle(PlayerPedId()) == 1 then
            --                                          screenX     screenY    width    height    
            DrawSprite('commonmenu', 'gradient_bgd',    0.915,       0.29,       0.13,    0.28,    0, 0, 0, 0, 140)
            DrawSprite('commonmenu', 'gradient_bgd',    0.915,       0.15,       0.13,    0.01,    0, 71, 125, 191, 255)
            DrawSprite('commonmenu', 'gradient_bgd',    0.915,       0.43,       0.13,    0.01,    0, 71, 125, 191, 255)

            local vehiclePersonal = exports.vehicleCore.GetVehiclePersonalData()

            local model, plate, owner, vStolen = nil, nil, nil, nil
            for i = 1, #vehiclePersonal do
                local vehicle = GetVehicleInDirection()
                if GetVehicleNumberPlateText(vehicle) == vehiclePersonal[i].plate then
                    if vehicle ~= nil then
                        model = vehiclePersonal[i].name
                        plate = vehiclePersonal[i].plate
                        owner = vehiclePersonal[i].owner
                        vStolen = vehiclePersonal[i].vStolen
                    end
                end
            end
            if model == nil then model = '~w~N/A'
            else model = model:gsub("^%l", string.upper) end

            if plate == nil then plate = '~w~N/A' end

            if owner == nil then owner = '~w~N/A' end

            if vStolen ~= 'true' then vStolen = '~w~N/A'
            else vStolen = '~r~Stolen' end

            ALPR:draw2d_Title(0.915, 0.16, 81, 149, 232, 'ALPR')

            ALPR:draw2d_Text(0.880, 0.220, 255, 255, 255, 'Model:')
            ALPR:draw2d_Text(0.938, 0.220, 247, 234, 134, '~y~'..model)

            ALPR:draw2d_Text(0.880, 0.260, 255, 255, 255, 'Plate:')
            ALPR:draw2d_Text(0.938, 0.260, 247, 234, 134, '~y~'..plate)

            ALPR:draw2d_Text(0.880, 0.300, 255, 255, 255, 'Owner:')
            ALPR:draw2d_Text(0.938, 0.300, 255, 255, 255, '~y~'..owner)

            ALPR:draw2d_Text(0.880, 0.340, 255, 255, 255, 'Status:')
            ALPR:draw2d_Text(0.938, 0.340, 255, 255, 255, vStolen)

            ALPR:draw2d_Text(0.880, 0.380, 255, 255, 255, 'Insurance:')
            ALPR:draw2d_Text(0.938, 0.380, 95, 140, 91, 'Basic')

            Sleep = 0
        end
        Citizen.Wait(Sleep)
    end
end)