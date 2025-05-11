local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local Client = {}
local Function = {}

local DeployObject = {
    ['cone']     = {id = 1, model = 'prop_mp_cone_01'},
    ['cone2']    = {id = 2, model = 'prop_mp_cone_04'},
    ['cone3']    = {id = 3, model = 'prop_air_conelight'},
    ['barrier']  = {id = 4, model = 'prop_mp_barrier_02b'},
    ['barrier2'] = {id = 5, model = 'prop_barrier_work05'},
    ['barrier3'] = {id = 6, model = 'prop_barrier_work06a'},
    ['barrier4'] = {id = 7, model = 'prop_barrier_wat_03b'},
    ['tape']     = {id = 8, model = 'prop_police_tape_01'},
}

local DestroyObject = {
    [GetHashKey('prop_mp_cone_01')] = "prop_mp_cone_01",
    [GetHashKey('prop_mp_cone_04')] = "prop_mp_cone_04",
    [GetHashKey('prop_air_conelight')] = "prop_air_conelight",
    [GetHashKey('prop_mp_barrier_02b')] = "prop_mp_barrier_02b",
    [GetHashKey('prop_barrier_work05')] = "prop_barrier_work05",
    [GetHashKey('prop_barrier_work06a')] = "prop_barrier_work06a",
    [GetHashKey('prop_barrier_wat_03b')] = "prop_barrier_wat_03b",

    [GetHashKey("prop_police_tape_01")] = "prop_police_tape_01",
    [GetHashKey("prop_police_tape_02")] = "prop_police_tape_02",
    [GetHashKey("prop_police_tape_03")] = "prop_police_tape_03",
    [GetHashKey("prop_police_tape_04")] = "prop_police_tape_04",
    [GetHashKey("prop_police_tape_05")] = "prop_police_tape_05",
    [GetHashKey("prop_police_tape_06")] = "prop_police_tape_06",
    [GetHashKey("prop_police_tape_07")] = "prop_police_tape_07",
    [GetHashKey("prop_police_tape_08")] = "prop_police_tape_08",
    [GetHashKey("prop_police_tape_09")] = "prop_police_tape_09",
    [GetHashKey("prop_police_tape_10")] = "prop_police_tape_10",
    [GetHashKey("prop_police_tape_11")] = "prop_police_tape_11",
    [GetHashKey("prop_police_tape_12")] = "prop_police_tape_12",
    [GetHashKey("prop_police_tape_13")] = "prop_police_tape_13",
    [GetHashKey("prop_police_tape_14")] = "prop_police_tape_14",
    

}

if Config.Debug then
    RegisterCommand('ctape', function(source, args)
        local playerCoords = GetEntityCoords(PlayerPedId())

        lib.requestModel(`prop_police_tape_01`, 500)

        CreateObject(GetHashKey('prop_police_tape_01'), playerCoords.x+1, playerCoords.y+1, playerCoords.z, true, true, false)
    end)
end

local PlayerData = {
    ShowObjectID = false
}

RegisterCommand('port', function(source, args)
    local option = tostring(args[1]):lower()

    if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

    if string.len(option) < 4 then
        vlib:ArgsNull('/port [lựa chọn]', 'Lựa chọn: ~r~create~w~, ~r~tape~w~, ~r~move~w~.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~r~[Lựa chọn khác]~w~ - ~r~show~w~ để xem các ID Tape xung quanh, ~r~destroy~w~ để tiến hành gỡ bỏ.')
        return vlib:SendClientMessage(playerId, 255, 255, 255, '~r~[Gợi ý]~w~ - Phần chỉnh sửa nhập 1 hoặc 0, 1 sẽ chuyển sang trạng thái chỉnh sửa, 0 là đặt dưới chân.')
    end

    if option == 'show' then
        PlayerData.ShowObjectID = not PlayerData.ShowObjectID
        if PlayerData.ShowObjectID then
            vlib:Notify(playerId, 6000, 'success', 'Bạn đã bật chế độ Show Object', 'Bây giờ bạn có thể xem Object ID liên quan đến Tape.')
        else
            vlib:Notify(playerId, 6000, 'success', 'Bạn đã tắt chế độ Show Object', 'Bây giờ bạn sẽ không thấy được bất kì Object ID liên quan đến Tape.')
        end
    elseif option == 'move' then
        local modelFilter
        for i = 1, #DeployObject do
            table.insert(modelFilter, DeployObject[i].model)
        end

        local object = ESX.Game.GetClosestObject(GetEntityCoords(PlayerPedId()), modelFilter)
        if object then
            local SpawnObject = exports.object_gizmo:useGizmo(object)

            ObjectData = {
                model = model,
                heading = GetEntityHeading(object),
                posX = SpawnObject.position.x,
                posY = SpawnObject.position.y,
                posZ = SpawnObject.position.z,
                rotX = SpawnObject.rotation.x,
                rotY = SpawnObject.rotation.y,
                rotZ = SpawnObject.rotation.z,
            }
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("AdvancedTape:server:UpdateObject", ObjToNet(object), ObjectData)
            else TriggerServerEvent("AdvancedTape:server:UpdateObject", ObjToNet(object), ObjectData)
            end
        end
    elseif option == 'destroy' then
        local object = ESX.Game.GetClosestObject(GetEntityCoords(PlayerPedId()), DestroyObject)
        if object ~= -1 then
            if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(object)) < 5 then
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent("AdvancedTape:server:RemoveObject", ObjToNet(object), object)
                else TriggerServerEvent("AdvancedTape:server:RemoveObject", ObjToNet(object), object)
                end
            else
                return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không xác định được Object', 'Bạn không đứng gần các Object liên quan đến Tape, Barrier, Cone...')
            end
        end
    elseif option == 'tape' then
        Client.EditTape()
    elseif option == 'create' then
        local options = {}
        for i, v in pairs(DeployObject) do
            table.insert(options, {value = i, label = i})
        end

        local input = lib.inputDialog('Create Barrier', {
            { type = 'select', label = 'Lựa chọn', options = options
            },
        })
        if not input then return end

        Client.Deploy(input[1])
    end

end)

Client.Deploy = function(option)
    local model = Function.GetPropFromName(option)

    if not model then
        return vlib:Notify(playerId, 6000, 'error', 'Lựa chọn không hợp lệ', 'Hãy kiểm tra lại lựa chọn của bạn, lựa chọn bạn vừa nhập không hợp lệ.')
    end

    local playerCoords = GetEntityCoords(PlayerPedId())
    lib.requestModel(model, 100)

    local forwardVector, rightVector, _, _ = GetEntityMatrix(PlayerPedId())

    local coords = vector3( playerCoords.x + forwardVector.x*1.0 + rightVector.x*0.2,
                            playerCoords.y + forwardVector.y*1.0 + rightVector.y*0.2,
                            playerCoords.z-1.0)

    local object = CreateObject(model, coords.x, coords.y, coords.z, true, true, false)
    local SpawnObject = exports.object_gizmo:useGizmo(object)

    ObjectData = {
        model = model,
        heading = GetEntityHeading(object),
        posX = SpawnObject.position.x,
        posY = SpawnObject.position.y,
        posZ = SpawnObject.position.z,
        rotX = SpawnObject.rotation.x,
        rotY = SpawnObject.rotation.y,
        rotZ = SpawnObject.rotation.z,
    }

    if DoesEntityExist(object) then
        DeleteObject(object)
        if DoesEntityExist(object) then DeleteEntity(object) end
    end
    local alert = lib.alertDialog({
        header = 'Xác nhận Deploy',
        content = 'Bạn có muốn đặt nó không?!',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Có',
            cancel  = 'Không'
        }
    })
     
    if alert == 'confirm' then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("AdvancedTape:server:CreateObject", ObjectData)
        else TriggerServerEvent("AdvancedTape:server:CreateObject", ObjectData)
        end
    end
end

Function.GetPropFromName = function(option)
    local results = nil
    for i, v in pairs(DeployObject) do
        if i == option then
            results = v.model
        end
    end
    return results
end

Function.Draw3DText = function(coords, text)
    SetTextColour(95, 123, 153, 150)
    SetTextScale(0.4, 0.4)
    SetTextFont(6)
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
        local Sleep = 1
        if PlayerData.ShowObjectID and Config.ShowObjectID then

            local modelFilter
            for i = 1, #DeployObject do
                table.insert(modelFilter, DeployObject[i].model)
            end


            local object = ESX.Game.GetClosestObject(GetEntityCoords(PlayerPedId()), modelFilter)
            if object then
                Function.Draw3DText(GetEntityCoords(object)+vec3(0.0,0.0,0.5),
                ('~w~ID: ~b~%s~n~~w~Deploy by ~b~%s'):format(object, Entity(object).state.Deployed or 'Khong xac dinh'))
                Sleep = 0
            end
        end

        -- local object = ESX.Game.GetClosestObject(GetEntityCoords(PlayerPedId()), DestroyObject)

        local object = lib.getNearbyObjects(GetEntityCoords(PlayerPedId()), 300)
        for _, data in pairs(DestroyObject) do
            for _, model in pairs(object) do
                if data == GetEntityModel(model.object) then
                    FreezeEntityPosition(model.object, true)
                    local pos = GetEntityCoords(model.object)
                    local citizen = lib.getNearbyPeds(pos, 500)
                    for i, v in pairs(citizen) do
                        if not IsPedAPlayer(v.ped) then
                            if GetVehiclePedIsIn(v.ped, false) ~= 0 then
                                local vehicleId = GetVehiclePedIsIn(v.ped, false)
                                DeleteEntity(v.ped)
                                DeleteEntity(vehicleId)
                                Sleep = 0
                            end
                        end
                    end
                end
            end
        end

        -- if object ~= -1 then
        --     FreezeEntityPosition(object, true)
        --     local pos = GetEntityCoords(object)
        --     local citizen = lib.getNearbyPeds(pos, 100)
        --     for i, v in pairs(citizen) do
        --         if not IsPedAPlayer(v.ped) then
        --             if GetVehiclePedIsIn(v.ped, false) ~= 0 then
        --                 local vehicleId = GetVehiclePedIsIn(v.ped, false)
        --                 DeleteEntity(v.ped)
        --                 DeleteEntity(vehicleId)
        --                 Sleep = 0
        --             end
        --         end 
        --     end

        -- end
        Citizen.Wait(Sleep)
    end
end)

local TapeData = {
    Value = 1,
    Entity = nil,
    Control = false,
    Interact = 0,
}

local TapeList = {
    ["prop_police_tape_01"] = { id = 1, hash = GetHashKey("prop_police_tape_01") },
    ["prop_police_tape_02"] = { id = 2, hash = GetHashKey("prop_police_tape_02") },
    ["prop_police_tape_03"] = { id = 3, hash = GetHashKey("prop_police_tape_03") },
    ["prop_police_tape_04"] = { id = 4, hash = GetHashKey("prop_police_tape_04") },
    ["prop_police_tape_05"] = { id = 5, hash = GetHashKey("prop_police_tape_05") },
    ["prop_police_tape_06"] = { id = 6, hash = GetHashKey("prop_police_tape_06") },
    ["prop_police_tape_07"] = { id = 7, hash = GetHashKey("prop_police_tape_07") },
    ["prop_police_tape_08"] = { id = 8, hash = GetHashKey("prop_police_tape_08") },
    ["prop_police_tape_09"] = { id = 9, hash = GetHashKey("prop_police_tape_09") },
    ["prop_police_tape_10"] = { id = 10, hash = GetHashKey("prop_police_tape_10") },
    ["prop_police_tape_11"] = { id = 11, hash = GetHashKey("prop_police_tape_11") },
    ["prop_police_tape_12"] = { id = 12, hash = GetHashKey("prop_police_tape_12") },
    ["prop_police_tape_13"] = { id = 13, hash = GetHashKey("prop_police_tape_13") },
    ["prop_police_tape_14"] = { id = 14, hash = GetHashKey("prop_police_tape_14") },
}

RegisterNUICallback('update-tape', function(data, cb)
    for i, v in pairs(TapeList) do
        if tonumber(v.id) == tonumber(data.value) then
            
            local coords   = GetEntityCoords(TapeData.Entity)
            local rotation = GetEntityRotation(TapeData.Entity, 5)
            local ObjectData = {
                heading = GetEntityHeading(TapeData.Entity),
                posX = coords.x,
                posY = coords.y,
                posZ = coords.z,
                rotX = rotation.x,
                rotY = rotation.y,
                rotZ = rotation.z,
            }
            
            DeleteObject(TapeData.Entity)
            object = CreateObject(v.hash, ObjectData.posX, ObjectData.posY, ObjectData.posZ-0.07, true, true, false)

            SetEntityRotation(object, rotation)
            SetEntityHeading(object, ObjectData.heading)

            TapeData.Entity = object
            TapeData.Value = data.value
        end
    end

    cb('ok')
end)

RegisterNUICallback('adjust-tape', function(data, cb)
    SetNuiFocus(false, false)
    local SpawnObject = exports.object_gizmo:useGizmo(TapeData.Entity)
    SetNuiFocus(true, true)

    local model = nil
    for i, v in pairs(TapeList) do
        if tonumber(v.id) == tonumber(TapeData.Value) then
            model = i
            break
        end
    end

    ObjectData = {
        model = model or 'prop_police_tape_03',
        heading = GetEntityHeading(TapeData.Entity),
        posX = SpawnObject.position.x,
        posY = SpawnObject.position.y,
        posZ = SpawnObject.position.z,
        rotX = SpawnObject.rotation.x,
        rotY = SpawnObject.rotation.y,
        rotZ = SpawnObject.rotation.z,
    }
    DeleteObject(TapeData.Entity)

    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent("AdvancedTape:server:CreateObject", ObjectData)
    else TriggerServerEvent("AdvancedTape:server:CreateObject", ObjectData)
    end

    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
    })
    TapeData = {
        Value = 0,
        Entity = nil,
        Control = false,
        Interact = 0,
    }   
    cb('ok')
end)


RegisterNUICallback('finish-tape', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
    })
    TapeData = {
        Value = 1,
        Entity = nil,
        Control = false,
        Interact = 0,
    }    
    cb('ok')
end)


RegisterNUICallback('hide-cursor', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 0
        if TapeData.Control then
            if IsControlPressed(0, 38) then
                SetNuiFocus(true, true)
                Sleep = 0
            end
        end 
        Citizen.Wait(Sleep)
    end
end)

Client.EditTape = function()
    TapeData.Control = true
    
    local modelFilter = {}
    for i, v in pairs(TapeList) do
        table.insert(modelFilter, i)
    end
    for _, v in pairs(TapeList) do
        local data = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 10.0)
        if GetEntityModel(data) == v.hash then
            SendNUIMessage({
                display = true,
                value = v.id,
            })
            SetNuiFocus(true, true)

            TapeData.Entity = data
            break
        end
    end
end
