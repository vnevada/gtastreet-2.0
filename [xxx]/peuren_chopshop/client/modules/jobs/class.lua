
local function streetNameAt(pos)
    local s1, s2 = GetStreetNameAtCoord(pos.x, pos.y, pos.z)
    local n1 = GetStreetNameFromHashKey(s1)
    local n2 = (s2 and s2 ~= 0) and GetStreetNameFromHashKey(s2) or nil
    if n2 and n2 ~= "" then
        return (("%s & %s"):format(n1, n2))
    end
    return n1
end

Jobs = {
    Data = {},

    Init = function()
        local result = lib.Framework.Callbacks.Trigger('peuren_chopshop:GetActiveJobs')
        if not result then return end

        for dealer,_ in pairs(result) do 
            for player,_ in pairs(result[dealer]) do
                for _,v in pairs(result[dealer][player]) do 
                    if not v.locked then 
                        Utils.CreateDropZone(v)
                    end
                end
            end
        end
    end,

    ---Creates mission data for the client
    ---@param data table
    ---@return table | nil
    Set = function(data)
        if not data then return end 

        Jobs.Data = data 
        Utils.CreateBlip('chop_vehicle', data.client.keyPos)
        Radar.Start(data.client.keyPos)
    end,


    HackedKeys = function()
        local veh = NetworkGetEntityFromNetworkId(Jobs.Data.client.vehicle.netId)
        if not DoesEntityExist(veh) then return end

        local plate = GetVehicleNumberPlateText(veh)
        if not plate then return end
        plate = plate:gsub('%s+', '')  -- bỏ khoảng trắng

        -- Trao chìa khoá sau khi hack
        TriggerServerEvent('VehicleControl:server:GiveKeyAfterHack', plate)
        lib.VehicleKeys.Give(veh, plate)
        lib.Fuel.SetFuel(veh, plate, 100.0)
        SetVehicleDoorsLocked(veh, 0)
        FreezeEntityPosition(veh, false)

        -- Chuyển blip từ điểm lấy key sang điểm dropoff
        Utils.RemoveBlip('chop_vehicle')
        Utils.CreateBlip('chop_location', Jobs.Data.client.dropOff.pos)

        -- Spawn guard & tạo nhiệm vụ dropoff
        Utils.SpawnGuardAnimal(Jobs.Data.location.guard, Jobs.Data.location.vehicle.pos)
        TriggerServerEvent('peuren_chopshop:CreateDropOff', Jobs.Data)

        -- ===== Dispatch =====
        if not Config.Dispatch.enabled then return end

        -- Lấy vị trí chiếc xe vừa hack (dùng table {x,y,z} để op-dispatch accept/Enter set waypoint)
        local p = Jobs.Data.location.vehicle.pos
        local posTbl = { x = p.x or p[1], y = p.y or p[2], z = p.z or p[3] }

        -- Phát hiện op-dispatch
        local hasOp =
            GetResourceState('op-dispatch') == 'started' or
            GetResourceState('op_dispatch') == 'started' or
            GetResourceState('Opto_dispatch') == 'started'

        -- Lấy tên xe hiển thị đẹp
        local modelHash = GetEntityModel(veh)
        local modelName = GetDisplayNameFromVehicleModel(modelHash)
        local niceName  = GetLabelText(modelName)
        if not niceName or niceName == "NULL" or niceName == "" then
            niceName = modelName
        end

        local id        = GetPlayerServerId(PlayerId())
        local colorTag  = Config.Dispatch.color or 1
        local policeJobs = (Config.Jobs and (Config.Jobs.policeJobs or Config.Jobs)) or { 'police' }

        if hasOp then
            -- (tuỳ hệ thống của bạn có dùng cooldown client của op-dispatch hay không)
            TriggerEvent('Opto_dispatch:Client:Cooldown')

            -- Gửi đúng event Vehicle Robbery của op-dispatch
            for _, job in pairs(policeJobs) do
                TriggerServerEvent('Opto_dispatch:Server:SendVehRob', job, posTbl, niceName, plate, colorTag, id)
            end

            if lib and lib.Notify then
                lib.Notify(lib.Locale and lib.Locale("police_called") or "Đã thông báo cho cảnh sát.", nil, "info")
            end
        else
            -- Fallback: dùng lib.Dispatch như cũ
            Config.Dispatch.pos         = vector3(posTbl.x, posTbl.y, posTbl.z)
            Config.Dispatch.police_jobs = policeJobs
            lib.Dispatch(Config.Dispatch)

            if lib and lib.Notify then
                lib.Notify(lib.Locale("police_called"), nil, "info")
            end
        end
    end,


    Remove = function(data)
        if not data then return end
        if data.id ~= Jobs.Data.id or data.dealer ~= Jobs.Data.dealer then return end

        local netId = data.client.vehicle.netId 
        local veh = NetworkGetEntityFromNetworkId(netId)
        lib.Framework.Callbacks.Trigger('peuren_chopshop:AddTaskProgress', data.dealer, 'disassemble', 1)

        if DoesEntityExist(veh) then 
            DeleteVehicle(veh)
        end

        Utils.RemoveBlip('chop_vehicle')
        Utils.RemoveBlip('chop_location')

        if data.client.zone then 
            lib.Poly.RemoveZone(data.client.zone)
        end

        for _,bone in pairs(data.location.bones) do
            lib.Target.RemoveBone(bone, { 
                lib.Locale('disassemble_part'),
                lib.Locale('disassemble_frame')
            })
        end

        lib.Framework.Callbacks.Trigger('peuren_chopshop:RemoveJob', data.dealer)

        Jobs.Data = {}
    end,
}