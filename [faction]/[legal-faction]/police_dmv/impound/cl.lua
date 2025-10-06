local playerId = GetPlayerServerId(PlayerId())

local BlipDMV
local Impound = {
    Location = vector3(401.937988, -1632.121216, 29.291929),
    InPoint = false,
    Radius = 4.0
}

-- Tạo Blip một lần
CreateThread(function()
    while not ESX.IsPlayerLoaded() do Wait(100) end
    BlipDMV = AddBlipForCoord(Impound.Location)
    SetBlipSprite(BlipDMV, 569)
    SetBlipColour(BlipDMV, 0)
    SetBlipScale(BlipDMV, 1.0)
    SetBlipDisplay(BlipDMV, 4)
    SetBlipAsShortRange(BlipDMV, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("DMV")
    EndTextCommandSetBlipName(BlipDMV)
end)

-- Vẽ Marker và thông báo
CreateThread(function()
    while true do
        local sleep = 2000

        if ESX.IsPlayerLoaded() and LocalPlayer.state.factionCategory == 'police' then
            local ped = PlayerPedId()
            local dist = #(GetEntityCoords(ped) - Impound.Location)

            if dist < 20 then
                DrawMarker(
                    1,
                    Impound.Location - vector3(0, 0, 1),
                    0.0, 0.0, 0.0,
                    0.0, 0.0, 0.0,
                    3.0, 3.0, 1.0,
                    255, 255, 255, 255,
                    false, false, 2, true, false, false, false
                )
                sleep = 0

                if dist > 5 then
                    Impound.InPoint = false
                end

                if dist < 2 and not Impound.InPoint then
                    lib.notify({
                        title = 'Giam xe',
                        description = 'Sử dụng lệnh /impound để giam phương tiện.',
                        type = 'inform'
                    })
                    Impound.InPoint = true
                elseif dist >= 2 and Impound.InPoint then
                    Impound.InPoint = false
                end
            end
        else
            sleep = 5000
        end

        Wait(sleep)
    end
end)


function GetVehicleInDirection(coordFrom, coordTo)
    local rayHandle = CastRayPointToPoint(coordFrom, coordTo, 10, PlayerPedId(), 0)
    local _, _, _, _, vehicle = GetRaycastResult(rayHandle)
    return vehicle
end

RegisterCommand('tow', function(_, args)
    local playerPed = PlayerPedId()
    local coordA = GetEntityCoords(playerPed, 1)
    local coordB = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0)
    local vehicle = GetVehicleInDirection(coordA, coordB)
    local towmodel = GetHashKey('flatbed')
    local isVehicleTow = IsVehicleModel(vehicle, towmodel)

    local targetVehicle = tonumber(args[1])
    if not targetVehicle or string.len(tostring(targetVehicle)) < 4 then
        return lib.notify({
            title = 'Flatbed',
            description = 'Sử dụng: /tow [Vehicle ID] (xem ID bằng /dl)',
            type = 'error'
        })
    end

    if not isVehicleTow then
        return lib.notify({
            title = 'Flatbed',
            description = 'Bạn cần nhìn về phía xe Flatbed để sử dụng /tow.',
            type = 'error'
        })
    end

    local flatbedCoords = GetEntityCoords(vehicle)
    local targetVehCoords = GetEntityCoords(targetVehicle)

    if #(flatbedCoords - targetVehCoords) > 10.0 then
        return lib.notify({
            title = 'Flatbed',
            description = ('Phương tiện %s cần ở gần Flatbed hơn.'):format(targetVehicle),
            type = 'error'
        })
    end

    if vehicle == targetVehicle then
        return lib.notify({
            title = 'Flatbed',
            description = 'Không thể kéo chính Flatbed.',
            type = 'error'
        })
    end

    local towedPlate = Entity(vehicle).state.TowedVehicle
    if towedPlate and towedPlate ~= '' and towedPlate ~= 'null' and towedPlate ~= '[]' and towedPlate ~= '{}' then
        return lib.notify({
            title = 'Flatbed',
            description = 'Phương tiện này đang chở một phương tiện khác. Hãy bỏ xuống trước.',
            type = 'error'
        })
    end

    local veh = ESX.Game.GetVehicles()
    for i = 1, #veh do
        if targetVehicle == veh[i] then
            AttachEntityToEntity(targetVehicle, vehicle, 20, -0.5, -5.0, 1.0, 0.0, 0.0, 0.0, false, false, false, false, 20, true)
            Entity(vehicle).state:set('TowedVehicle', GetVehicleNumberPlateText(targetVehicle), true)
            lib.notify({
                title = 'Flatbed',
                description = 'Phương tiện đã được đưa lên Flatbed.',
                type = 'success'
            })
            break
        end
    end
end)


RegisterCommand('untow', function()
    local ok, err = pcall(function()
        local playerPed = PlayerPedId()
        local coordA = GetEntityCoords(playerPed, 1)
        local coordB = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0)
        local vehicle = GetVehicleInDirection(coordA, coordB)
        local towmodel = GetHashKey('flatbed')
        local isVehicleTow = IsVehicleModel(vehicle, towmodel)

        if not isVehicleTow then
            return lib.notify({
                title = 'Flatbed',
                description = 'Bạn cần nhìn về phía xe Flatbed để sử dụng /untow.',
                type = 'error'
            })
        end

        local towedPlate = Entity(vehicle).state.TowedVehicle
        if not towedPlate or towedPlate == '' or towedPlate == 'null' or towedPlate == '[]' or towedPlate == '{}' then
            return lib.notify({
                title = 'Flatbed',
                description = 'Flatbed hiện không chở phương tiện nào.',
                type = 'error'
            })
        end

        local vehList = ESX.Game.GetVehicles()
        local found = false
        for i = 1, #vehList do
            if towedPlate == GetVehicleNumberPlateText(vehList[i]) then
                DetachEntity(vehList[i], true, true)
                Entity(vehicle).state:set('TowedVehicle', nil, true)
                found = true
                lib.notify({
                    title = 'Flatbed',
                    description = 'Phương tiện đã được bỏ xuống khỏi Flatbed.',
                    type = 'success'
                })
                break
            end
        end

        if not found then
            lib.notify({
                title = 'Flatbed',
                description = 'Không tìm thấy phương tiện đã được chở.',
                type = 'error'
            })
        end
    end)

    if not ok then
        print('[UNTOW] Lỗi không xác định:', err)
    end
end)

local function GetVehiclesInImpoundZone()
    local result = {}
    local all = ESX.Game.GetVehicles() -- có sẵn trong ESX
    for i = 1, #all do
        local veh = all[i]
        if DoesEntityExist(veh) then
            local dist = #(GetEntityCoords(veh) - Impound.Location)
            if dist <= Impound.Radius then
                -- (tuỳ chọn) loại trừ flatbed khỏi danh sách
                -- if IsVehicleModel(veh, `flatbed`) then goto continue end
                table.insert(result, veh)
            end
        end
        ::continue::
    end
    return result
end

RegisterCommand('impound', function()
    local ok, err = pcall(function()
        -- phải đứng trong vùng DMV
        local ped = PlayerPedId()
        if #(GetEntityCoords(ped) - Impound.Location) > 2.0 then
            return lib.notify({ title = 'Impound', description = 'Bạn không ở gần khu vực giam xe.', type = 'error' })
        end

        -- tìm xe trong vùng
        local vehInZone = GetVehiclesInImpoundZone()
        local count = #vehInZone

        if count == 0 then
            return lib.notify({
                title = 'Impound',
                description = ('Không tìm thấy phương tiện trong bán kính %.1fm.'):format(Impound.Radius),
                type = 'error'
            })
        end

        if count > 1 then
            return lib.notify({
                title = 'Impound',
                description = ('Có %d phương tiện trong vùng. Vui lòng chỉ để lại 1 chiếc để tránh nhầm lẫn.'):format(count),
                type = 'error'
            })
        end

        -- chính xác 1 chiếc: lấy plate để giam
        local targetVeh = vehInZone[1]
        local plate = GetVehicleNumberPlateText(targetVeh)
        if not plate or plate == '' then
            return lib.notify({
                title = 'Impound',
                description = 'Không đọc được biển số phương tiện.',
                type = 'error'
            })
        end

        -- nhập lý do + tiền phạt
        local input = lib.inputDialog('Giam phương tiện', {
            { type = 'input', label = 'Lý do', required = true },
            { type = 'number', label = 'Số tiền phạt', icon = 'dollar', required = true },
        })
        if not input or not input[1] or not input[2] then return end

        local data = {
            reason = input[1],
            price = input[2]
        }

        -- gọi callback server để xử lý impound (giữ nguyên như cũ)
        ESX.TriggerServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(cb)
            if not cb or not cb.results then
                return lib.notify({ title = 'Impound', description = 'Lỗi không xác định từ server.', type = 'error' })
            end

            if cb.results == 'false1' then
                lib.notify({ title = 'Impound', description = 'Xe không có chủ.', type = 'error' })
            elseif cb.results == 'false2' then
                lib.notify({ title = 'Impound', description = 'Chỉ giam xe personal/business.', type = 'error' })
            elseif cb.results == 'success' then
                -- (tuỳ chọn) bạn có thể xoá entity tại chỗ nếu server đã xác nhận
                -- DeleteEntity(targetVeh)
                lib.notify({ title = 'Impound', description = 'Đã giam phương tiện thành công.', type = 'success' })
            else
                lib.notify({ title = 'Impound', description = 'Có lỗi xảy ra khi giam phương tiện.', type = 'error' })
            end
        end, plate, data)
    end)

    if not ok then
        print('[IMPOUND] Lỗi không xác định:', err)
    end
end)

-- Impound with Flatbed
-- RegisterCommand('impound', function()
--     local ok, err = pcall(function()
--         local ped = PlayerPedId()
--         if #(GetEntityCoords(ped) - Impound.Location) > 2.0 then
--             return lib.notify({ title = 'Impound', description = 'Bạn không ở gần khu vực giam xe.', type = 'error' })
--         end

--         local flatbed = GetVehiclePedIsIn(ped, false)
--         if not DoesEntityExist(flatbed) or not IsVehicleModel(flatbed, `flatbed`) then
--             return lib.notify({ title = 'Impound', description = 'Bạn phải ngồi trên Flatbed.', type = 'error' })
--         end

--         local plate = DoesEntityExist(flatbed) and Entity(flatbed).state.TowedVehicle
--         if not plate then
--             return lib.notify({ title = 'Impound', description = 'Flatbed không chở phương tiện nào.', type = 'error' })
--         end

--         local input = lib.inputDialog('Giam phương tiện', {
--             { type = 'input', label = 'Lý do', required = true },
--             { type = 'number', label = 'Số tiền phạt', icon = 'dollar', required = true },
--         })

--         if not input or not input[1] or not input[2] then return end

--         local data = {
--             reason = input[1],
--             price = input[2]
--         }

--         ESX.TriggerServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(cb)
--             if not cb or not cb.results then
--                 return lib.notify({ title = 'Impound', description = 'Lỗi không xác định từ server.', type = 'error' })
--             end

--             if cb.results == 'false1' then
--                 lib.notify({ title = 'Impound', description = 'Xe không có chủ.', type = 'error' })
--             elseif cb.results == 'false2' then
--                 lib.notify({ title = 'Impound', description = 'Chỉ giam xe personal/business.', type = 'error' })
--             elseif cb.results == 'success' then
--                 Entity(flatbed).state:set('TowedVehicle', nil, true)
--                 lib.notify({ title = 'Impound', description = 'Đã giam phương tiện thành công.', type = 'success' })
--             else
--                 lib.notify({ title = 'Impound', description = 'Có lỗi xảy ra khi giam phương tiện.', type = 'error' })
--             end
--         end, plate, data)
--     end)

--     if not ok then
--         print('[IMPOUND] Lỗi không xác định:', err)
--     end
-- end)
