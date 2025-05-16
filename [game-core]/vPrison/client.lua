local playerId = GetPlayerServerId(PlayerId())
local playerInCells = nil

function Draw3DText(coords, text)
    local camCoords = GetGameplayCamCoord()
    local dist = #(coords - camCoords)
    local scale = 70 / (GetGameplayCamFov() * dist)
    SetTextColour(91, 148, 89, 255)
    SetTextScale(scale, scale)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.InPrison == true then
                Sleep = 1000
                for i, v in pairs(Config.Job) do
                    if v.status > 0 then
                        v.status = v.status - 1
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 5000
            if LocalPlayer.state.InPrison == true then
                if not playerInCells or GetEntityHealth(PlayerPedId()) < (GetEntityMaxHealth(PlayerPedId()) - 80) then
                    RespawnOnPrison()
                    SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
                end

                local playerCoords = GetEntityCoords(PlayerPedId())
                for i, v in pairs(ESX.Game.GetPlayers()) do
                    if Player(GetPlayerServerId(v)).state.InPrison and not Player(GetPlayerServerId(v)).state.OOCPrison then
                        local pCoords = GetEntityCoords(GetPlayerPed(v))
                        local dist = #(playerCoords - pCoords)
                        if dist < 10 then
                            Sleep = 5
                            Draw3DText(pCoords+vector(0.0,0.0, 1.05), ('A%s-%s'):format(playerInCells or GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId())))
                        end
                    end
                end

                for i, v in pairs(Config.Job) do
                    local Coords = vec3(v.coords.x, v.coords.y, v.coords.z)
                    local dist = #(playerCoords - Coords)
                    if dist < 3 then
                        Sleep = 5
                        if v.status == 0 then
                            Draw3DText(Coords, '~g~Work~n~~w~[E]')
                            if IsControlPressed(1, 38) then
                                SetEntityCoords(PlayerPedId(), Coords-vector3(0.0,0.0,1.0))
                                SetEntityHeading(PlayerPedId(), v.coords.w)
                                if lib.progressBar({
                                    duration = v.duration,
                                    label = v.label,
                                    useWhileDead = false,
                                    canCancel = true,
                                    disable = {
                                        move = true,
                                        car = true,
                                    },
                                    anim = {
                                        dict = v.dict,
                                        clip = v.clip,
                                    },
                                }) then 
                                    local timeLeft = LocalPlayer.state.PrisonTimeLeft
                                    LocalPlayer.state:set('PrisonTimeLeft', timeLeft - (v.fixTime or 10), true)
                                    v.status = 60
                                end
                            end
                        else
                            Draw3DText(Coords, ('~g~Work~n~~w~%s'):format(v.status))
                        end
                    end
                end

                local foodCoords = vector3(1779.492310, 2589.775879, 46.097798)
                local dist = #(playerCoords - foodCoords)
                if dist < 3 then
                    Sleep = 5
                    if IsControlPressed(1, 38) then
                        TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 100)
                        TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 100)
                    end
                    Draw3DText(foodCoords, '~g~Canteen~n~~w~[E]')
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterNetEvent('vPrison:client:ReupdateClothing', function()
    if GetEntityModel(PlayerPedId()) == `mp_m_freemode_01` then -- mp male
        random = math.random(1, #Config.Clothing['male'])
        SetPedComponentVariation(PlayerPedId(), 11, Config.Clothing['male'][random].jacket, 1)
        SetPedComponentVariation(PlayerPedId(), 8, Config.Clothing['male'][random].shirt, 1)
        SetPedComponentVariation(PlayerPedId(), 3, Config.Clothing['male'][random].hand)
        SetPedComponentVariation(PlayerPedId(), 4, Config.Clothing['male'][random].pants, Config.Clothing['male'][random].pantsTexture)
        SetPedComponentVariation(PlayerPedId(), 6, Config.Clothing['male'][random].shoes)

        
        SetPedComponentVariation(PlayerPedId(), 1, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 5, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 7, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 9, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 10, 0, 0)
    end
end)

function RespawnOnPrison()
    local random = math.random(#Config.Cells)
    playerInCells = random
    local Coords = vec3(Config.Cells[random].x, Config.Cells[random].y, Config.Cells[random].z)
    SetEntityCoords(PlayerPedId(), Coords)
    SetEntityHeading(PlayerPedId(), Config.Cells[random].w)
    exports.core_function:SendClientMessage(playerId, 255, 255, 255, ('~y~[Prison]~s~ Bạn đã được vào ~y~Cell #%s~w~.'):format(playerInCells))
    TriggerEvent('vPrison:client:ReupdateClothing')
end

RegisterNetEvent('vPrison:client:ReupdateClothing', function()
    if GetEntityModel(PlayerPedId()) == `mp_m_freemode_01` then -- mp male
        random = math.random(1, #Config.Clothing['male'])
        SetPedComponentVariation(PlayerPedId(), 11, Config.Clothing['male'][random].jacket, 1)
        SetPedComponentVariation(PlayerPedId(), 8, Config.Clothing['male'][random].shirt, 1)
        SetPedComponentVariation(PlayerPedId(), 3, Config.Clothing['male'][random].hand)
        SetPedComponentVariation(PlayerPedId(), 4, Config.Clothing['male'][random].pants, Config.Clothing['male'][random].pantsTexture)
        SetPedComponentVariation(PlayerPedId(), 6, Config.Clothing['male'][random].shoes)

        
        SetPedComponentVariation(PlayerPedId(), 1, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 5, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 7, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 9, 0, 0)
        SetPedComponentVariation(PlayerPedId(), 10, 0, 0)
    end
end)

-- RegisterCommand('setplayerprison', function()
--     LocalPlayer.state:set('InPrison', true, true)
--     LocalPlayer.state:set('PrisonTimeLeft', 900, true)
-- end)

-- RegisterCommand('door', function(src, args)
--     AddDoorToSystem('doorgatecell', 430324891, vector3(1785.807, 2590.021, 44.79351))
--     DoorSystemSetDoorState('doorgatecell', true)
-- end)

-- RegisterCommand("change", function(source, args)


--     local freemode_model = GetHashKey("mp_m_freemode_01")

--     if args[1]:lower() == 'f' then
--         freemode_model = GetHashKey("mp_f_freemode_01")
--     end
	
--     if IsModelInCdimage(freemode_model) and IsModelValid(freemode_model) then
--         RequestModel(freemode_model)
--         while not HasModelLoaded(freemode_model) do
--             Wait(50)
--         end

--         SetPlayerModel(PlayerId(), freemode_model)
--         local player_ped = PlayerPedId()
--         SetPedComponentVariation(player_ped, 0, 0, 0, 2)
--         SetPedComponentVariation(player_ped, 2, 11, 4, 2)
--         SetPedComponentVariation(player_ped, 4, 1, 5, 2)
--         SetPedComponentVariation(player_ped, 6, 1, 0, 2)
--         SetPedComponentVariation(player_ped, 11, 7, 2, 2)
--     end
-- end)

-- local Coords

-- Citizen.CreateThread(function()
--     print('Anti Teleport: Enable')
--     while true do
--         local Sleep = 500
        
--         Coords = GetEntityCoords(PlayerPedId())
--         Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 1000
        
--         if #(GetEntityCoords(PlayerPedId()) - Coords) > 100 then
--             print('Đi đâu zậy ba?????')
--         end
--         Wait(Sleep)
--     end
-- end)