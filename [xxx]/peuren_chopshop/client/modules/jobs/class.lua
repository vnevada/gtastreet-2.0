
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
        local data = Jobs and Jobs.Data
        if not data or not data.client or not data.client.vehicle or not data.client.vehicle.netId then
            print("^1[HackedKeys]^7 Thiếu Jobs.Data.client.vehicle.netId")
            return
        end

        local veh = NetworkGetEntityFromNetworkId(data.client.vehicle.netId)
        if not DoesEntityExist(veh) then
            print("^1[HackedKeys]^7 Vehicle không tồn tại từ netId")
            return
        end

        local plate = GetVehicleNumberPlateText(veh)
        if not plate or plate == "" then return end
        plate = plate:gsub("%s+", "") -- bỏ khoảng trắng

        -- Trao chìa khoá sau khi hack
        TriggerServerEvent("VehicleControl:server:GiveKeyAfterHack", plate)
        if lib and lib.VehicleKeys and lib.VehicleKeys.Give then
            lib.VehicleKeys.Give(veh, plate)
        end
        if lib and lib.Fuel and lib.Fuel.SetFuel then
            lib.Fuel.SetFuel(veh, plate, 100.0)
        end
        SetVehicleDoorsLocked(veh, 1)     -- 1=unlocked đối với nhiều build; nếu muốn chắc chắn: 0
        SetVehicleDoorsLocked(veh, 0)
        FreezeEntityPosition(veh, false)

        -- Blip nhiệm vụ
        Utils.RemoveBlip("chop_vehicle")
        if data.client.dropOff and data.client.dropOff.pos then
            Utils.CreateBlip("chop_location", data.client.dropOff.pos)
        end

        -- Guard + tạo dropoff
        if data.location and data.location.guard and data.location.vehicle and data.location.vehicle.pos then
            Utils.SpawnGuardAnimal(data.location.guard, data.location.vehicle.pos)
        end
        TriggerServerEvent("peuren_chopshop:CreateDropOff", data)

        -- ===== Dispatch =====
        if not (Config and Config.Dispatch and Config.Dispatch.enabled) then return end

        -- Lấy vị trí chiếc xe vừa hack, ép về table {x,y,z} (PHẢI là table để Enter trong op-dispatch hoạt động)
        local p = data.location and data.location.vehicle and data.location.vehicle.pos
        if not p then
            print("^3[HackedKeys]^7 Không có Jobs.Data.location.vehicle.pos, bỏ qua dispatch")
            return
        end
        local posTbl = {
            x = tonumber(p.x or p[1]) or 0.0,
            y = tonumber(p.y or p[2]) or 0.0,
            z = tonumber(p.z or p[3]) or 0.0
        }

        -- Tên xe hiển thị đẹp
        local modelHash = GetEntityModel(veh)
        local modelName = GetDisplayNameFromVehicleModel(modelHash)
        local niceName  = GetLabelText(modelName)
        if not niceName or niceName == "NULL" or niceName == "" then
            niceName = modelName
        end

        local id         = GetPlayerServerId(PlayerId())
        local r, g, b = GetVehicleColor(veh)
        local colorString = r .. ', ' .. g .. ', ' .. b
        local policeJobs = (Config.Jobs and (Config.Jobs.policeJobs or Config.Jobs)) or { "police" }

        local hasOp =
            GetResourceState("op-dispatch")  == "started" or
            GetResourceState("op_dispatch")   == "started" or
            GetResourceState("Opto_dispatch") == "started"

        if hasOp then
            -- (Nếu bạn đang dùng cooldown client của op-dispatch)
            TriggerEvent("Opto_dispatch:Client:Cooldown")

            -- Gửi đúng event Vehicle Robbery -> panel có Calls, Enter đặt waypoint
            for _, job in pairs(policeJobs) do
                TriggerServerEvent("Opto_dispatch:Server:SendVehRob", job, posTbl, niceName, plate, colorString, id)
            end

            if lib and lib.Notify then
                lib.Notify(lib.Locale and lib.Locale("police_called") or "Đã thông báo cho cảnh sát.", nil, "info")
            end
        else
            -- Fallback: dùng lib.Dispatch
            Config.Dispatch.pos         = vector3(posTbl.x, posTbl.y, posTbl.z)
            Config.Dispatch.police_jobs = policeJobs
            if lib and lib.Dispatch then
                lib.Dispatch(Config.Dispatch)
            end
            if lib and lib.Notify then
                lib.Notify(lib.Locale and lib.Locale("police_called") or "Đã thông báo cho cảnh sát.", nil, "info")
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