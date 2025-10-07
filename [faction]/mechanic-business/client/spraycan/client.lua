local v         = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

local SprayInfo = {
    entity      = nil,
    plate       = nil,
    primary     = nil,
    secondary   = nil,
    default     = {status = false, percent = 0},
    position    = {
        ['engine']      = {id = 4, text = 'Phia truoc xe',  status = false, percent = 0},
        ['window_lf']   = {id = 0, text = 'Cua xe chinh',   status = false, percent = 0},
        ['window_lr']   = {id = 2, text = 'Cua xe phu 3',   status = false, percent = 0},
        ['window_rf']   = {id = 1, text = 'Cua xe phu 2',   status = false, percent = 0},
        ['window_rr']   = {id = 3, text = 'Cua xe phu 4',   status = false, percent = 0},
        ['platelight']  = {id = 5, text = 'Phia sau xe',    status = false, percent = 0},
    },
    accessary   = 6,
}

RegisterNetEvent('SprayCan:client:UseItem', function()
    ExecuteCommand('spraycan')
end)

RegisterCommand('spraycan', function(source)
    if exports.ox_inventory:GetItemCount('spraycan') < 1 then
        return v:Notify(playerId, 6000, 'error', 'Không có bình sơn', 'Bạn cần có bình sơn (Spraycan) để thực hiện hành động này.')
    end

    if SprayInfo.entity then
        ClearSpraycan()
        StartSpraycan()
    else
        StartSpraycan()
    end
end)

-- RegisterCommand('debug', function(source)
--     local playerCoords  = GetEntityCoords(PlayerPedId())
--     local vehicleId     = lib.getClosestVehicle(playerCoords, 3, true)

--     for i = 0, 5 do
--         print(DoesVehicleHaveDoor(vehicleId, i), i)
--     end
-- end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if SprayInfo.entity then
            local playerCoords      = GetEntityCoords(PlayerPedId())
            local vehicleCoords = GetEntityCoords(SprayInfo.entity)
            local dist          = #(playerCoords - vehicleCoords)
            if dist < 10 then
                if IsControlPressed(0, 47) then

                    local maxDist = 3.0
                    if #(playerCoords - vehicleCoords) < maxDist then
                        if not SprayInfo.default.status then
                            if SprayInfo.default.percent < 100 then SprayInfo.default.percent += 3.0
                            else SprayInfo.default.status = true
                            end
                        end
                    end

                    -- for accessary, data in pairs(SprayInfo.position) do
                    --     local accessaryCoords   = GetWorldPositionOfEntityBone(SprayInfo.entity, GetEntityBoneIndexByName(SprayInfo.entity, accessary))                    
                    --     local maxDist = 1.3
                    --     if accessary == 'engine' then maxDist = 2.0 end
                    --     if accessary == 'platelight' then maxDist = 2.0 end
                    --     if #(playerCoords - accessaryCoords) < maxDist then
                    --         if not data.status then
                    --             if data.percent < 100 then data.percent += 0.5
                    --             else data.status = true
                    --             end
                    --         end
                    --     end
                    --     Sleep = 1
                    -- end

                    if not IsEntityPlayingAnim(PlayerPedId(), "anim@scripted@freemode@postertag@graffiti_spray@male@", "spray_can_var_01_male", 1) then
                        ExecuteCommand('e tag3')
                    end

                    RequestNamedPtfxAsset('scr_playerlamgraff')
                    while not HasNamedPtfxAssetLoaded('scr_playerlamgraff') do
                        Citizen.Wait(100)
                    end
                    -- TriggerServerEvent('InteractSound_SV:PlayWithinDistance', GetPlayerServerId(PlayerId()), 0.2, 'graffiti-shake', 0.0)
                    UseParticleFxAssetNextCall('scr_playerlamgraff')
                    particle = StartParticleFxLoopedOnPedBone('scr_lamgraff_paint_spray', PlayerPedId(), 0.08, 0.06, 0.0, 0.0, -95.0, 180.0, 6286, 1.0, false, false, false)
                    
                    SetParticleFxLoopedAlpha(particle, 0.2)
                    SetParticleFxLoopedScale(particle, 0.3)
                else
                    if not IsEntityPlayingAnim(PlayerPedId(), "anim@scripted@freemode@postertag@graffiti_spray@male@", "shake_can_male", 1) then
                        ExecuteCommand('e tag')
                    end
                    RemoveParticleFxFromEntity(PlayerPedId())
                end

                local count = 0
                -- for accessary, data in pairs(SprayInfo.position) do
                --     if data.status then count += 1 end
                -- end
                if SprayInfo.default.status then count += 1 end

                if count > 0 then
                    FinalSpraycan()
                    ExecuteCommand('e c')
                    ClearPedTasksImmediately(PlayerPedId())
                    Wait(1000)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function StartSpraycan()

    local playerCoords  = GetEntityCoords(PlayerPedId())
    local vehicleId     = lib.getClosestVehicle(playerCoords, 3, true)
    local onVehicle     = GetVehiclePedIsIn(PlayerPedId())

    if onVehicle ~= 0 then
        return v:Notify(playerId, 6000, 'error', 'Không được ngồi trên xe', 'Bạn không thể thực hiện lệnh này khi nhân vật của bạn đang ngồi trên xe.')
    end

    if not vehicleId then 
        return v:Notify(playerId, 6000, 'error', 'Không xác định được phương tiện', 'Bạn cần đứng gần bất kì 1 phương tiện nào đó để có thể thực hiện lệnh này.')
    end

    local input = lib.inputDialog('Lựa chọn màu xe', {
        {type = 'color', label = 'Primary Colour', description = 'Đây là màu chính của phương tiện', default = 'rgb(255, 255, 255)', format = 'rgb'},
        {type = 'color', label = 'Secondary Colour', description = 'Đây là màu phụ của phương tiện', default = 'rgb(255, 255, 255)', format = 'rgb'},
    })

    if not input then
        return ClearSpraycan()
    end

    if not input[1] or not input[2] then
        return ClearSpraycan()
    end
    
    SprayInfo.primary = tostring(input[1])
    SprayInfo.secondary = tostring(input[2])
    SprayInfo.entity = vehicleId
    SprayInfo.plate  = GetVehicleNumberPlateText(vehicleId)

    ExecuteCommand('e tag')

    print('start')

    while SprayInfo.entity do
        local Sleep = 1000
        local vehicleCoords = GetEntityCoords(SprayInfo.entity)
        local dist          = #(vehicleCoords - playerCoords)
        if dist < 5 then
            -- for accessary, data in pairs(SprayInfo.position) do
                -- local accessaryCoords = GetWorldPositionOfEntityBone(SprayInfo.entity, GetEntityBoneIndexByName(SprayInfo.entity, accessary))
                -- if data.status then
                --     Draw3DText(accessaryCoords, ('~w~%s~n~~g~Hoan thanh'):format(data.text, data.percent))
                -- else
                --     Draw3DText(accessaryCoords, ('~w~%s~n~Hoan thien: ~y~%0.0f%%'):format(data.text, data.percent))
                -- end
            -- end
            if SprayInfo.default.status then
                Draw3DText(vehicleCoords, ('~w~Son phuong tien~n~~g~Hoan thanh'):format(SprayInfo.default.percent))
            else
                print(SprayInfo.default.percent)
                Draw3DText(vehicleCoords, ('~w~Son phuong tien~n~Hoan thien: ~y~%0.1f%%'):format(SprayInfo.default.percent))
            end
            Draw2DText('~w~Giu phim ~g~G~w~ de son xe', 4, 0.008, 0.75, 1)
            Draw2DText('~y~/spraycan~w~ de ket thuc qua trinh son xe', 4, 0.008, 0.775, 1)
            Sleep = 1
        end
        Citizen.Wait(Sleep)
    end
end

function FinalSpraycan()
    RemoveParticleFxFromEntity(PlayerPedId())
    local primary = MapToRGBColour(SprayInfo.primary)
    local secondary = MapToRGBColour(SprayInfo.secondary)

    local vehicle = ESX.Game.GetVehicles()
    for i = 1, #vehicle do
        if string.match(GetVehicleNumberPlateText(vehicle[i]), SprayInfo.plate) then
            SetVehicleCustomPrimaryColour(vehicle[i], tonumber(primary.r), tonumber(primary.g), tonumber(primary.b))
            SetVehicleCustomSecondaryColour(vehicle[i], tonumber(secondary.r), tonumber(secondary.g), tonumber(secondary.b))
            break
        end
    end
    
    SprayInfo = {
        entity      = nil,
        plate       = nil,
        primary     = nil,
        secondary   = nil,
        default     = {status = false, percent = 0},
        position    = {
            ['engine']      = {text = 'Phia truoc xe',  status = false, percent = 0},
            ['window_lf']   = {text = 'Cua xe chinh',   status = false, percent = 0},
            ['window_lr']   = {text = 'Cua xe phu 3',   status = false, percent = 0},
            ['window_rf']   = {text = 'Cua xe phu 2',   status = false, percent = 0},
            ['window_rr']   = {text = 'Cua xe phu 4',   status = false, percent = 0},
            ['platelight']  = {text = 'Phia sau xe',    status = false, percent = 0},
        },
        accessary   = 6,
    }
    ExecuteCommand('e c')
    ClearPedTasksImmediately(PlayerPedId())
end

function ClearSpraycan()
    SprayInfo = {
        entity      = nil,
        plate       = nil,
        primary     = nil,
        secondary   = nil,
        position    = {
            ['engine']      = {text = 'Phia truoc xe',  status = false, percent = 0},
            ['window_lf']   = {text = 'Cua xe chinh',   status = false, percent = 0},
            ['window_lr']   = {text = 'Cua xe phu 3',   status = false, percent = 0},
            ['window_rf']   = {text = 'Cua xe phu 2',   status = false, percent = 0},
            ['window_rr']   = {text = 'Cua xe phu 4',   status = false, percent = 0},
            ['platelight']  = {text = 'Phia sau xe',    status = false, percent = 0},
        },
        accessary   = 6,
    }
end

RegisterCommand('neon', function(source, args)
    local veh = GetVehiclePedIsIn(PlayerPedId())
    SetVehicleNeonLightsColour(veh, tonumber(args[2]), tonumber(args[3]), tonumber(args[4]))

    ToggleVehicleMod(veh, 22, true) -- toggle xenon
    SetVehicleHeadlightsColour(veh, tonumber(args[1]))

    SetVehicleNeonLightEnabled(veh, 0, true)
	SetVehicleNeonLightEnabled(veh, 1, true)
	SetVehicleNeonLightEnabled(veh, 2, true)
	SetVehicleNeonLightEnabled(veh, 3, true)
    SetVehicleNitroEnabled(veh, true)
end)









-- -- client.lua (in your spray resource)

-- -- Convert string rgb(255, 255, 255) to r,g,b
-- local function MapToRGBColour(str)
--     local r, g, b = str:match("rgb%((%d+),%s*(%d+),%s*(%d+)%)")
--     return { r = tonumber(r), g = tonumber(g), b = tonumber(b) }
-- end

exports("applySpray", function()
    TriggerEvent("spray:apply")
end)

RegisterNetEvent("spray:apply", function()
    print("spray:apply")
    local ped = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)
    local vehicle = lib.getClosestVehicle(playerCoords, 3, true)

    if vehicle == 0 or not DoesEntityExist(vehicle) then
        return lib.notify({
            title = "Lỗi",
            description = "Không tìm thấy phương tiện gần bạn!",
            type = "error"
        })
    end

    -- Dialog
    local input = lib.inputDialog('Lựa chọn màu xe', {
        {type = 'color', label = 'Primary Colour', description = 'Đây là màu chính của phương tiện', default = 'rgb(255, 255, 255)', format = 'rgb'},
        {type = 'color', label = 'Secondary Colour', description = 'Đây là màu phụ của phương tiện', default = 'rgb(255, 255, 255)', format = 'rgb'},
    })

    if not input or not input[1] or not input[2] then
        return lib.notify({
            title = "Hủy",
            description = "Bạn đã đóng hộp thoại hoặc chưa chọn đủ màu!",
            type = "warning"
        })
    end

    -- Convert dialog result to RGB table
    local primary = MapToRGBColour(input[1])
    local secondary = MapToRGBColour(input[2])

    -- Debug (optional)
    -- print(("Primary: %s, %s, %s"):format(primary.r, primary.g, primary.b))
    -- print(("Secondary: %s, %s, %s"):format(secondary.r, secondary.g, secondary.b))

    -- Apply immediately (force numbers with tonumber)
    -- SetVehicleCustomPrimaryColour(vehicle, tonumber(primary.r), tonumber(primary.g), tonumber(primary.b))
    -- SetVehicleCustomSecondaryColour(vehicle, tonumber(secondary.r), tonumber(secondary.g), tonumber(secondary.b))
    
    TriggerServerEvent("spray:server:syncColor", VehToNet(vehicle), primary, secondary)

    lib.notify({
        title = "Thành công",
        description = "Xe đã được sơn lại thành công!",
        type = "success"
    })
end)


RegisterNetEvent("spray:client:applyColor", function(vehNet, primary, secondary)
    local vehicle = NetToVeh(vehNet)
    if DoesEntityExist(vehicle) then
        SetVehicleCustomPrimaryColour(vehicle, tonumber(primary.r), tonumber(primary.g), tonumber(primary.b))
        SetVehicleCustomSecondaryColour(vehicle, tonumber(secondary.r), tonumber(secondary.g), tonumber(secondary.b))
    end
end)