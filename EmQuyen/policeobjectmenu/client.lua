ESX = exports["es_extended"]:getSharedObject()

function RotToDirection(rot)
    local radZ = math.rad(rot.z)
    local radX = math.rad(rot.x)
    local cosX = math.cos(radX)
    return vector3(-math.sin(radZ) * cosX, math.cos(radZ) * cosX, math.sin(radX))
end

local objectList = {
    { label = "Road Sign 06A", model = "prop_sign_road_06a", image = "prop_sign_road_06a.png" },
    { label = "Traffic Divider", model = "prop_trafficdiv_02", image = "prop_trafficdiv_02.png" },
    { label = "Road Sign 01A", model = "prop_sign_road_01a", image = "prop_sign_road_01a.png" },
    { label = "Red/White Barrier A", model = "prop_mp_barrier_01", image = "prop_mp_barrier_01.png" },
    { label = "Red/White Barrier B", model = "prop_mp_barrier_01b", image = "prop_mp_barrier_01b.png" },
    { label = "Arrow Barrier", model = "prop_mp_arrow_barrier_01", image = "prop_mp_arrow_barrier_01.png" },
    { label = "Air Cone Light", model = "prop_air_conelight", image = "prop_air_conelight.png" },
    { label = "Floating Cone", model = "prop_cone_float_1", image = "prop_cone_float_1.png" },
    { label = "Work Barrier", model = "prop_barrier_work05", image = "prop_barrier_work05.png" },
    { label = "Gazebo", model = "prop_gazebo_02", image = "prop_gazebo_02.png" },
}

RegisterCommand("policeobj", function()
    ESX.TriggerServerCallback("policeobj:checkPolice", function(isPolice)
        if isPolice then
            SetNuiFocus(true, true)
            SendNUIMessage({
                type = "showMenu",
                objects = objectList
            })
        else
            ESX.ShowNotification("Bạn không phải là cảnh sát!")
        end
    end)
end)


RegisterNUICallback("spawnObject", function(data, cb)
    local model = data.model
    local modelHash = GetHashKey(model)
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(0)
    end

    local camCoords = GetGameplayCamCoord()
    local camRot = GetGameplayCamRot(2)
    local forwardDir = RotToDirection(camRot)
    local initialPos = camCoords + forwardDir * 5.0

    local previewObj = CreateObject(modelHash, initialPos.x, initialPos.y, initialPos.z, false, false, false)
    SetEntityHeading(previewObj, camRot.z)
    PlaceObjectOnGroundProperly(previewObj)
    SetEntityAlpha(previewObj, 150, false)
    SetEntityCollision(previewObj, false, true)

    local verticalOffset = 0.0
    local verticalAdjustSpeed = 0.1
    local rotSpeed = 1.0

    Citizen.CreateThread(function()
        local editing = true
        local confirmed = false
        TriggerEvent("chat:addMessage", { args = { "[Chỉnh sửa] Di chuyển chuột để định vị object. Nhấn E để xoay, Z/X để điều chỉnh lên/xuống. Chuột trái xác nhận, chuột phải hủy." } })

        while editing do
            local camPos = GetGameplayCamCoord()
            local camRot = GetGameplayCamRot(2)
            local forwardDir = RotToDirection(camRot)
            local rayEnd = camPos + forwardDir * 1000.0

            local rayHandle = StartShapeTestRay(camPos, rayEnd, -1, PlayerPedId(), 0)
            local _, hit, hitCoords = GetShapeTestResult(rayHandle)
            if hit then
                local newPos = vector3(hitCoords.x, hitCoords.y, hitCoords.z + verticalOffset)
                SetEntityCoords(previewObj, newPos.x, newPos.y, newPos.z, false, false, false, true)
            end

            if IsControlPressed(0, 38) then
                SetEntityHeading(previewObj, GetEntityHeading(previewObj) + rotSpeed)
            end

            if IsControlPressed(0, 20) then
                verticalOffset = verticalOffset + verticalAdjustSpeed
            end
            if IsControlPressed(0, 73) then
                verticalOffset = verticalOffset - verticalAdjustSpeed
            end

            if IsControlJustPressed(0, 24) then
                confirmed = true
                editing = false
            end
            if IsControlJustPressed(0, 25) then
                confirmed = false
                editing = false
            end

            Wait(0)
        end

        if confirmed then
            local pos = GetEntityCoords(previewObj)
            local heading = GetEntityHeading(previewObj)
            DeleteEntity(previewObj)

            local realObj = CreateObject(modelHash, pos.x, pos.y, pos.z, true, true, true)
            SetEntityHeading(realObj, heading)
            PlaceObjectOnGroundProperly(realObj)
            FreezeEntityPosition(realObj, true)

            local netId = ObjToNet(realObj)
            SetNetworkIdExistsOnAllMachines(netId, true)
            SetNetworkIdCanMigrate(netId, true)
            NetworkRegisterEntityAsNetworked(realObj)

            TriggerServerEvent("policeobj:registerObject", model, pos, heading, netId)

            SendNUIMessage({
                type = "objectSpawned",
                model = model,
                id = netId
            })
            TriggerEvent("chat:addMessage", { args = { "[Chỉnh sửa] Đã đặt object." } })
        else
            DeleteEntity(previewObj)
            TriggerEvent("chat:addMessage", { args = { "[Chỉnh sửa] Hủy đặt object." } })
        end
    end)

    cb("ok")
end)

RegisterNUICallback("closeMenu", function(_, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)

RegisterNUICallback("deleteObject", function(data, cb)
    local netId = data.id
    if NetworkDoesEntityExistWithNetworkId(netId) then
        local entity = NetToObj(netId)
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
    end
    cb("ok")
end)
