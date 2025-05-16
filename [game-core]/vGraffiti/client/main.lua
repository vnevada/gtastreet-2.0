exports('graffiti', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            if data.metadata.durability < 1 then return end

            ShowNUIMenu()
		end
	end)
end)

function StartSpray(model, hash)
    PlaceGraffiti(hash, function(result, coords, rotation)
        if result then
            local tempAlpha = 50
            local rate = '~w~[~r~||||||||||~w~]'
            local tempSpray = CreateObjectNoOffset(hash, coords, false, false, false)

            SetEntityRotation(tempSpray, rotation.x, rotation.y, rotation.z)
            FreezeEntityPosition(tempSpray, true)
            SetEntityAlpha(tempSpray, tempAlpha, false)

            while tempSpray do
                local Sleep = 1000
                local playerCoords      = GetEntityCoords(PlayerPedId())
                local tempSprayCoords = GetEntityCoords(tempSpray)
                local dist          = #(playerCoords - tempSprayCoords)
                if dist < 10 then
                    if IsControlPressed(0, 38) then
                        
                        if not IsEntityPlayingAnim(PlayerPedId(), "anim@scripted@freemode@postertag@graffiti_spray@male@", "spray_can_var_01_male", 49) then
                            ClearPedTasksImmediately(PlayerPedId())
                            ExecuteCommand('e tag3')
                        end
    
                        RequestNamedPtfxAsset('scr_playerlamgraff')
                        while not HasNamedPtfxAssetLoaded('scr_playerlamgraff') do
                            Citizen.Wait(100)
                        end
                        UseParticleFxAssetNextCall('scr_playerlamgraff')
                        particle = StartParticleFxLoopedOnPedBone('scr_lamgraff_paint_spray', PlayerPedId(), 0.08, 0.06, 0.0, 0.0, -95.0, 180.0, 6286, 1.0, false, false, false)
                        
                        SetParticleFxLoopedAlpha(particle, 0.2)
                        SetParticleFxLoopedScale(particle, 0.3)

                        local maxDist = 5.0
                        if #(playerCoords - tempSprayCoords) < maxDist then
                            if tempAlpha <= 255 then
                                if tempAlpha >= 65 then rate = '~w~[~g~|~r~|||||||||~w~]' end
                                if tempAlpha >= 90 then rate = '~w~[~g~||~r~||||||||~w~]' end
                                if tempAlpha >= 110 then rate = '~w~[~g~|||~r~|||||||~w~]' end
                                if tempAlpha >= 130 then rate = '~w~[~g~||||~r~||||||~w~]' end
                                if tempAlpha >= 150 then rate = '~w~[~g~|||||~r~|||||~w~]' end
                                if tempAlpha >= 170 then rate = '~w~[~g~||||||~r~||||~w~]' end
                                if tempAlpha >= 190 then rate = '~w~[~g~|||||||~r~|||~w~]' end
                                if tempAlpha >= 210 then rate = '~w~[~g~||||||||~r~||~w~]' end
                                if tempAlpha >= 230 then rate = '~w~[~g~|||||||||~r~|~w~]' end
                                if tempAlpha >= 250 then rate = '~w~[~g~||||||||||~w~]' end
                                tempAlpha = tempAlpha+0.3
                                SetEntityAlpha(tempSpray, math.floor(tempAlpha), false)
                            else
                                DeleteObject(tempSpray)
                                FinishSpray(model, coords, rotation)
                                break
                            end
                        end
                    else
                        if not IsEntityPlayingAnim(PlayerPedId(), "anim@scripted@freemode@postertag@graffiti_spray@male@", "shake_can_male", 49) then
                            ClearPedTasksImmediately(PlayerPedId())
                            ExecuteCommand('e tag')
                        end
                        RemoveParticleFxFromEntity(PlayerPedId())
                    end
                    Client.Function.Draw3DText(('%s'):format(rate), tempSprayCoords)
                    Sleep = 1
                else
                    DeleteObject(tempSpray)
                    break
                end
                Citizen.Wait(Sleep)
            end
        end
    end)
end

function FinishSpray(model, coords, rotation)
    ExecuteCommand('e c')
    RemoveParticleFxFromEntity(PlayerPedId())
    ClearPedTasksImmediately(PlayerPedId())

    local callback = lib.callback.await('vGraffiti:callback:CreateGraffiti', source, model, coords, rotation)

    if callback then Notify(6000, 'success', 'Bạn đã sơn tường thành công')
    else Notify(6000, 'error', 'Có lỗi xảy ra...') end
end

RegisterNetEvent('vGraffiti:client:UpdateGraffiti', function()
    Config.ClientData = lib.callback.await('vGraffiti:callback:GetGraffitiData', source)
    print('Graffiti Debug: Đã cập nhật dữ liệu mới từ Graffiti')
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 5000
            if json.encode(Config.ClientData) == '[]' or not Config.ClientData then
                Config.ClientData = lib.callback.await('vGraffiti:callback:GetGraffitiData', source)
                Sleep = 1
            else
                if Config.ClientData then
                    for i, v in pairs(Config.ClientData) do
                        local gCoords   = json.decode(v.coords)
                        local gRotation = json.decode(v.rotation)

                        local GraffitiSpawned = false
                        local object = lib.getNearbyObjects(vec3(gCoords.x, gCoords.y, gCoords.z), 1)
                        for _, obj in pairs(object) do
                            if GetEntityModel(obj.object) == GetHashKey(v.model) then
                                GraffitiSpawned = true
                                if GetEntityAlpha(obj.object) ~= v.alpha then
                                    SetEntityAlpha(obj.object, v.alpha, false)
                                end
                            end
                        end
                        if not GraffitiSpawned then
                            object = CreateObjectNoOffset(v.model, vec3(gCoords.x, gCoords.y, gCoords.z), false, false, false)
                            SetEntityRotation(object, gRotation.x, gRotation.y, gRotation.z)
                            FreezeEntityPosition(object, true)
                            SetEntityAlpha(object, v.alpha, false)
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)