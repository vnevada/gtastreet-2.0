local playerId = GetPlayerServerId(PlayerId())

--- @param hash: Ped Models
--- @param coords: vector4
--- @param isNetwork: boolen
--- @return PedId (and netId if isNetwork == true)

CreateNPC = function(model, coords, isNetwork, interaction)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    RemoveNPC(ped, interaction)

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    if interaction then
        JobInteraction(ped)
    end
    return ped
end

RemoveNPC = function(entity, interaction)
    if DoesEntityExist(entity) then
        if interaction then
            if Config.Interaction == 'is_interaction' then
                exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
            end
        end
        DeleteEntity(entity)
    end
end

---@param text string resource name
---@param coords table Vector3 (X, Y, Z)
---@return boolean
Draw3DText = function(text, coords)
    local onScreen, _x, _y = World3dToScreen2d(coords.x,coords.y,coords.z)
    local p = GetGameplayCamCoords()
    local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, coords.x,coords.y,coords.z, 1)
    local scale = (1 / distance) * (1.3)
    local fov = (1 / GetGameplayCamFov()) * 75
    local scale = scale * fov * (1.3)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(scale, scale)
    SetTextFont(8)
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


-- Lưu target theo entity để remove khi cần
local PizzaTargets = {}   -- [entity] = { dotId = "string" }

JobInteraction = function(entity)
    if not entity or not DoesEntityExist(entity) then return end

    -- Gỡ cũ nếu có (tránh nhân đôi)
    RemoveJobInteraction(entity)

    -- 1) Gắn option trực tiếp lên entity
    exports.ox_target:addLocalEntity(entity, {
        {
            name     = ('pizza:%s:menu'):format(tostring(entity)),
            icon     = 'fa-solid fa-pizza-slice',
            label    = 'Pizza Delivery Menu',
            distance = 2.2,
            onSelect = function()
                ShowMainMenu()
            end
        }
    })

    -- 2) Hiển thị dot phía trên đầu NPC để eye dễ bám
    local pos   = GetEntityCoords(entity)
    local dotId = ('pizza_dot_%s'):format(tostring(entity))
    -- xoá trước nếu trùng id
    exports.ox_target:RemoveIndicatorDot(dotId)
    exports.ox_target:AddIndicatorDot(dotId, vec3(pos.x, pos.y, pos.z + 1.0), {
        distance = 3.0,
        zOffset  = 0.0, -- đã cộng Z ở trên
    })

    PizzaTargets[entity] = { dotId = dotId }
end

-- Dọn target cho entity
RemoveJobInteraction = function(entity)
    local rec = PizzaTargets[entity]
    if rec then
        if rec.dotId then
            pcall(function() exports.ox_target:RemoveIndicatorDot(rec.dotId) end)
        end
        PizzaTargets[entity] = nil
    end
    -- luôn thử removeLocalEntity để chắc chắn dọn option cũ
    pcall(function() exports.ox_target:removeLocalEntity(entity) end)
end

-- (khuyến nghị) dọn khi resource stop
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for ent, rec in pairs(PizzaTargets) do
        if rec and rec.dotId then
            pcall(function() exports.ox_target:RemoveIndicatorDot(rec.dotId) end)
        end
        pcall(function() exports.ox_target:removeLocalEntity(ent) end)
        PizzaTargets[ent] = nil
    end
end)



AddEventHandler('JobInteract:client:Confirm', function(data)
    if data == Config.JobName then
        if exports.ox_inventory:GetItemCount('phone') < 1 then
            return exports['core_function']:SendErrorMessage(playerId, 'Bạn ~r~cần có 1 chiếc điện thoại~w~ để làm công việc này.')
        end
        exports['job_function']:SetPlayerJob(playerId, 'side', 'Pizza Delivery')
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'pizzadelivery', 'Pizza Delivery Co.', 'Bạn đã được nhận vào Pizza Delivery Co.')
    end
end)

AddEventHandler('JobInteract:client:Leave', function(data)
    if data == Config.JobName then
        exports['job_function']:SetPlayerJob(playerId, 'side', 'Không có')
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'pizzadelivery', 'Pizza Delivery Co.', 'Bạn đã nghỉ việc tại Pizza Delivery Co.')
    end
end)

AddEventHandler('JobInteract:client:Rent', function(data)
    if data == Config.JobName then
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'pizzadelivery', 'Pizza Delivery Co.', 'Bạn đã thuê 1 chiếc Boxville, hãy đi theo định vị.')
        StartJob()
    end
end)

AddEventHandler('JobInteract:client:UnRent', function(data)
    if data == Config.JobName then
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'pizzadelivery', 'Pizza Delivery Co.', 'Bạn đã trả phương tiện cho công ty.')
        lib.callback.await('PizzaDelivery:callback:RemoveVehicle', source)
    end
end)

function ShowMainMenu()
    local pJob = LocalPlayer.state.sideJob

    if pJob == Config.JobName then
        Renting = lib.callback.await('PizzaDelivery:callback:CheckVehicleRental', source)
        exports.job_interact:JobInteract('side', Config.JobName, pJob ~= Config.JobName, true, not Renting, Renting, 'Công việc giao hàng', 'Công việc Pizza Delivery đang tuyển nhân viên với mức lương hấp dẫn.')
    else
        exports.job_interact:JobInteract('side', Config.JobName, pJob ~= Config.JobName, false, false, false, 'Công việc giao hàng', 'Công việc Pizza Delivery đang tuyển nhân viên với mức lương hấp dẫn.') 
    end
end

function GenerationSpawnCoords(step)
    step = step
    local results = nil
    while step > 0 do
        for i, v in pairs(Config.SpawnVehicles) do
            local Coords = vec3(v.x, v.y, v.z)
            if ESX.Game.IsSpawnPointClear(Coords , 1.5) then
                step = 0
                results = v
                break
            end
        end
        step -= 1
        Wait(1000)
    end
    return results
end

function GetVehiclePlateClosetPlayer(plate, dist)
    local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), dist)
    local results  = false
    for i, v in pairs(vehicles) do
        if GetVehicleNumberPlateText(v.vehicle) == plate or string.match(GetVehicleNumberPlateText(v.vehicle), plate) then
            results = true
        end
    end
    return results
end