local playerId = GetPlayerServerId(PlayerId())

local NPC = nil

local VehicleBlip = nil

local ZoneBlips = nil
local PlayerData = {
    GetTrashbag     = false,
    TrashBagWeight  = 0,
    PropTrashbag    = nil,

    Classify        = false,
}


Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local distance = #(GetEntityCoords(PlayerPedId()) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
        if distance < 50 then
            if not NPC then
                NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
            else
                distance = #(GetEntityCoords(NPC) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
                if distance > 5 then
                    NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
                end
            end
        else
            if NPC then
                RemoveNPC(NPC)
            end
        end
        Wait(Sleep)
    end
end)

function StartJob()
    local results = nil
    local VehicleCoords = CheckVehicleSpawn()
    if not VehicleCoords then 
        return vlib:Notify(playerId, 6000, 'error', Languages('VEHICLE_CANNOT_BE_RETRIEVED_TITLE'), Languages('VEHICLE_CANNOT_BE_RETRIEVED_CONTENT'))
    end

    ESX.Game.SpawnVehicle("trash", vec3(VehicleCoords.x, VehicleCoords.y, VehicleCoords.z), VehicleCoords.w , function(vehicle)

        local plate = "GC" .. GeneratePlate()
        SetVehicleNumberPlateText(vehicle, plate)

        local TrashData = {
            Zone = lib.callback.await('GarbageCollector:callback:GetZoneAvailable'),
            Garbage = {
                ['Recycling'] = {Weight = 0},
                ['Organic']   = {Weight = 0},
                ['Inorganic'] = {Weight = 0},
            },
            Weight = 0,
            Owner = LocalPlayer.state.playerName,
            OwnerID = GetPlayerServerId(PlayerId())
        }

        TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicle), 'TrashData', TrashData)
        Entity(vehicle).state:set('Locked', true, true)
        SetVehicleDoorsLocked(vehicle, 2)

        local Data = LocalPlayer.state.GarbageCollector
        Data.IsVehicle = {ID = vehicle, Plate = plate}
        LocalPlayer.state:set('GarbageCollector', Data, true)


        vlib:Notify(playerId, 6000, 'success', Languages('VEHICLE_RETRIEVED_SUCCESSFULLY_TITLE'), Languages('VEHICLE_RETRIEVED_SUCCESSFULLY_CONTENT'))
        
        Data = LocalPlayer.state.GarbageCollector
        while not Data.IsVehicle do
            print(json.encode(Data))
            Wait(100)
        end

        if Data.Party.ID ~= '' then
            TriggerNetEvent('GarbageCollector:server:StartJobFromParty', Data.Party.ID, Data.IsVehicle.Plate)
            SetVehicleGarbageZone()
            TriggerNetEvent('GarbageCollector:server:SendPartyMessage', Data.Party.ID, '~y~[Gợi ý]~s~ Hãy sử dụng ~y~/gcpoint~s~ nếu không thấy khu vực gom rác, ~y~/gcblip~s~ để reset Blip trên Map, ~y~/gcdebug~s~ để show Debug, ~y~/gcbag~s~ để loại bỏ rác trên tay.')
        else
            TriggerNetEvent('GarbageCollector:server:GivePlayerKeys', Data.IsVehicle.Plate)
            vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Gợi ý]~s~ Hãy sử dụng ~y~/gcpoint~s~ nếu không thấy khu vực gom rác, ~y~/gcblip~s~ để reset Blip trên Map, ~y~/gcdebug~s~ để show Debug, ~y~/gcbag~s~ để loại bỏ rác trên tay.')
        end
        results = true
    end)
    while not results do
        Wait(100)
    end
    return results
end

function ReturnVehicle()
    local Data = LocalPlayer.state.GarbageCollector
    if Data.IsVehicle then
        if Data.IsVehicle.Plate then
            -- print('Remove Vehicle From Plate:', Data.IsVehicle.Plate)
            local response = lib.callback.await('GarbageCollector:callback:RemoveVehicle', source, Data.IsVehicle.Plate)
            ResetVehicleData(Data.Party.ID)
            if response then
                vlib:Notify(playerId, 6000, 'hint', Languages('VEHICLE_AVAILABLE_TITLE'), Languages('VEHICLE_AVAILABLE_CONTENT'))
            else
                vlib:Notify(playerId, 6000, 'hint', Languages('NO_VEHICLE_AVAILABLE_TITLE'), Languages('NO_VEHICLE_AVAILABLE_CONTENT'))
            end
        end
    else
        return vlib:Notify(playerId, 6000, 'hint', Languages('NO_VEHICLE_DATA_AVAILABLE_TITLE'), Languages('NO_VEHICLE_DATA_AVAILABLE_CONTENT'))

    end
end

function SetPlayerClothes()
    for i, v in pairs(Config.Clothing) do
        if GetEntityModel(PlayerPedId()) == i then
            for _, Data in pairs(v.Outfit) do
                SetPedComponentVariation(PlayerPedId(), Data.Component, Data.Drawable, 0, 0)
            end
            for _, Data in pairs(v.HideComponent) do
                SetPedComponentVariation(PlayerPedId(), Data.Component, Data.Drawable, 0, 0)
            end
        end
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local Data = LocalPlayer.state.GarbageCollector
        if Data then
            if Data.IsVehicle then
                if GetVehiclePedIsIn(PlayerPedId(), false) ~= Data.IsVehicle.ID then
                    if Config.Job.Vehicle.Blips then
                        if not VehicleBlip then
                            VehicleBlip = AddBlipForCoord(GetEntityCoords(Data.IsVehicle.ID))
                            SetBlipSprite(VehicleBlip, 1)
                            SetBlipDisplay(VehicleBlip, 4)
                            SetBlipScale(VehicleBlip, 0.8)
                            SetBlipColour(VehicleBlip, 82)
                            SetBlipAsShortRange(VehicleBlip, true)
                            BeginTextCommandSetBlipName("STRING")
                            AddTextComponentString("Trashmaster")
                            EndTextCommandSetBlipName(VehicleBlip)
                        end
                    end

                    if Config.Job.Vehicle.Marker then
                        DrawMarker(0, GetEntityCoords(Data.IsVehicle.ID) + vector3(0.0,0.0,3.5), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 31, 161, 48, 255, true, false, 2, true, false, false, false)
                    end

                    local vehicleId   = Data.IsVehicle.ID
                    local vData = Entity(vehicleId).state.TrashData
                    if vData then
                        local plateCoords = GetWorldPositionOfEntityBone(vehicleId, GetEntityBoneIndexByName(vehicleId, "platelight"))
                        if #(plateCoords - GetEntityCoords(PlayerPedId())) < 10 or GetVehiclePedIsIn(PlayerPedId(), false) == vehicleId then
                            Data = LocalPlayer.state.GarbageCollector
                            if not vData.Garbage then
                                vData.Garbage = {
                                    ['Trashbag']  = {},
                                    ['Recycling'] = {{Weight = 0}},
                                    ['Organic']   = {{Weight = 0}},
                                    ['Inorganic'] = {{Weight = 0}},
                                }
                                -- Entity(vehicleId).state:set('TrashData', vData, true)
                                TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)
                            end
                            
                            if not vData.Classify and not vData.Disposal then
                                local GarbageData = GetGarbageData(2, vehicleId)

                                Draw3DText(plateCoords+vec3(0.0,0.0,1.0), 255, 0.4, ('~g~Trashmaster Weight ~w~[%s/%sg]'):format(Entity(vehicleId).state.TrashData.Weight, Config.Job.Vehicle.Weight))
                                Draw3DText(plateCoords+vec3(0.0,0.0,0.8), 255, 0.4, (('~g~Trashbag ~w~[%s bao]'):format(GarbageData['Trashbag'].Bag or 0)))
                                Sleep = 0
                            else
                                if vData.Disposal then
                                    local GarbageData = GetGarbageData(1, vehicleId)

                                    Draw3DText(plateCoords+vec3(0.0,0.0,0.8), 255, 0.4, ('~g~Recycling ~w~[%sg]~n~~g~Organic ~w~[%sg]~n~~g~Inorganic ~w~[%sg]'):format(GarbageData['Recycling'].Weight, GarbageData['Organic'].Weight, GarbageData['Inorganic'].Weight))
                                    Sleep = 0
                                end
                            end
                        end
                    end

                    Sleep = 0
                else
                    if GetVehiclePedIsIn(PlayerPedId(), false) == Data.IsVehicle.ID then
                        if VehicleBlip then
                            RemoveBlip(VehicleBlip)
                        end
                        SetVehicleGarbageZone()

                        local vehicleId   = Data.IsVehicle.ID
                        local vData = Entity(vehicleId).state.TrashData
                        if vData then
                            local plateCoords = GetWorldPositionOfEntityBone(vehicleId, GetEntityBoneIndexByName(vehicleId, "platelight"))
                            if #(plateCoords - GetEntityCoords(PlayerPedId())) < 10 or GetVehiclePedIsIn(PlayerPedId(), false) == vehicleId then
                                Data = LocalPlayer.state.GarbageCollector
                                if not vData.Garbage then
                                    vData.Garbage = {
                                        ['Trashbag']  = {},
                                        ['Recycling'] = {{Weight = 0}},
                                        ['Organic']   = {{Weight = 0}},
                                        ['Inorganic'] = {{Weight = 0}},
                                    }
                                    -- Entity(vehicleId).state:set('TrashData', vData, true)
                                    TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)
                                end
                                
                                if not vData.Classify and not vData.Disposal then
                                    local GarbageData = GetGarbageData(2, vehicleId)

                                    Draw3DText(plateCoords+vec3(0.0,0.0,1.0), 255, 0.4, ('~g~Trashmaster Weight ~w~[%s/%sg]'):format(Entity(vehicleId).state.TrashData.Weight, Config.Job.Vehicle.Weight))
                                    Draw3DText(plateCoords+vec3(0.0,0.0,0.8), 255, 0.4, (('~g~Trashbag ~w~[%s bao]'):format(GarbageData['Trashbag'].Bag or 0)))
                                    Sleep = 0
                                else
                                    if vData.Disposal then
                                        local GarbageData = GetGarbageData(1, vehicleId)

                                        Draw3DText(plateCoords+vec3(0.0,0.0,0.8), 255, 0.4, ('~g~Recycling ~w~[%sg]~n~~g~Organic ~w~[%sg]~n~~g~Inorganic ~w~[%sg]'):format(GarbageData['Recycling'].Weight, GarbageData['Organic'].Weight, GarbageData['Inorganic'].Weight))
                                        Sleep = 0
                                    end
                                end
                            end
                        end
                    end
                end
            else
                if VehicleBlip then
                    RemoveBlip(VehicleBlip)
                end
            end
        end
        Wait(Sleep)
    end
end)

RegisterCommand('gcpoint', function(source)
    local Data = LocalPlayer.state.GarbageCollector
    if Data.IsVehicle then
        RemoveBlip(ZoneBlips)
        SetVehicleGarbageZone(true)
    else
        print('Garbage Collector - Debug: Vehicle ID không có hoặc không hợp lệ.')
    end
end)

function SetVehicleGarbageZone(status)
    local Data = LocalPlayer.state.GarbageCollector
    local vData = Entity(Data.IsVehicle.ID).state.TrashData
    if vData then
        if not vData.Zone then
            local zone = lib.callback.await('GarbageCollector:callback:GetZoneAvailable')
            
            vData.Zone = zone
            TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', vData)

            if Data.Party.ID ~= '' then
                TriggerNetEvent('GarbageCollector:server:SendPartyMessage', Data.Party.ID, ('~g~[Garbage Collector]~s~ Hãy di chuyển đến ~g~%s~s~ để thu gom rác.'):format(zone))
            else
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~g~[Garbage Collector]~s~ Hãy di chuyển đến ~g~%s~s~ để thu gom rác.'):format(zone))
            end
        else
            if status then
                RemoveBlip(ZoneBlips)
                if not vData.Disposal then
                    for i, v in pairs(Config.GarbageZone) do
                        if i == vData.Zone then
                            ZoneBlips = AddBlipForRadius(v.Coords.x, v.Coords.y, v.Coords.z, v.Distance/1.7)

                            SetBlipHighDetail(ZoneBlips, true)
                            SetBlipColour(ZoneBlips, 82)
                            SetBlipAlpha(ZoneBlips, 200)
                            vlib:SendClientMessage(playerId, 255, 255, 255, ('~g~[Garbage Collector]~s~ Hãy di chuyển đến ~g~%s~s~ để thu gom rác.'):format(vData.Zone))
                        end
                    end
                end
            end
        end
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        local Data = LocalPlayer.state.GarbageCollector
        if Data then
            if Data.IsVehicle then
                local vData = Entity(Data.IsVehicle.ID).state.TrashData
                if vData then
                    if vData.Zone then
                        for i, v in pairs(Config.GarbageZone) do
                            if i == vData.Zone then
                                if ZoneBlips and not vData.Disposal and not vData.Classify then
                                    if vData.Disposal and ZoneBlips then
                                        RemoveBlip(ZoneBlips)
                                    end

                                    local object = lib.getNearbyObjects(v.Coords, v.Distance/1.7)
                                    for _, dumpster in pairs(Config.Job.Dumpster) do
                                        for _, model in pairs(object) do
                                            local pDist = #(GetEntityCoords(model.object) - GetEntityCoords(PlayerPedId()))
                                            if GetEntityModel(model.object) == dumpster and not PlayerData.GetTrashbag
                                            and not Entity(model.object).state.Trashbag then
                                                SetEntityDrawOutline(model.object, false)
                                                if pDist < 5 then
                                                    local RBGA = Config.ZoneData.Garbage.Outline.RBGA
                                                    SetEntityDrawOutline(model.object, true)
                                                    SetEntityDrawOutlineColor(RBGA[1], RBGA[2], RBGA[3], RBGA[4])
                                                    
                                                    if pDist < 2 then
                                                        if IsControlPressed(0, Config.Keys.Garbage.Pickup) then
                                                            SetEntityDrawOutline(model.object, false)
                                                            Entity(model.object).state:set('Trashbag', true, true)
                                                            TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', ObjToNet(model.object), 'Trashbag', true)
                                                            SetPlayerTrashbag()
                                                            Wait(1000)
                                                        end
                                                    
                                                        if Config.ZoneData.Garbage.Marker then
                                                            DrawMarker(0, GetEntityCoords(model.object) + vector3(0.0,0.0,2.3), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 31, 161, 48, 255, true, false, 2, true, false, false, false)
                                                        end
                                                        Sleep = 1
                                                    end
                                                else
                                                    SetEntityDrawOutline(model.object, false)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                else
                    if ZoneBlips then
                        RemoveBlip(ZoneBlips)
                    end
                end
            else
                if ZoneBlips then
                    RemoveBlip(ZoneBlips)
                end
            end
        else
            if ZoneBlips then
                RemoveBlip(ZoneBlips)
            end
        end
        Wait(Sleep)
    end
end)

function SetPlayerTrashbag()
    if not PlayerData.GetTrashbag then

        local dict, clip = "mini@repair", "fixing_a_ped"
        ESX.Streaming.RequestAnimDict(dict)

        ClearPedTasksImmediately(PlayerPedId())
        TaskPlayAnim(PlayerPedId(), dict, clip, 1.0, -1.0,-1,1, 0, false, false, false)
        Wait(2000)
        ClearPedTasks(PlayerPedId())
        

        dict, clip = 'anim@heists@narcotics@trash', 'walk'
        ESX.Streaming.RequestAnimDict(dict)

        ESX.Streaming.RequestModel(Config.Job.Props['Trashbag'].model)

        PlayerData.PropTrashbag = CreateObject(GetHashKey(Config.Job.Props['Trashbag'].model), 0, 0, 0, true, true, true)
    
        local offset = Config.Job.Props['Trashbag'].offset
        AttachEntityToEntity(PlayerData.PropTrashbag, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), Config.Job.Props['Trashbag'].bone), offset.x, offset.y, offset.z, offset.rx, offset.ry, offset.rz, true, true, false, true, 1, true)
        TaskPlayAnim(PlayerPedId(), dict, clip, 1.0, -1.0,-1,49,0,0, 0,0)


        local WeightRandom = math.random(Config.Trashbag.Min, Config.Trashbag.Max)
        exports['vteam_2dtext']:Show2DText(('+1 Trashbag (%sg)'):format(WeightRandom))

        PlayerData.GetTrashbag = true

        local Data  = LocalPlayer.state.GarbageCollector
        if Data.IsVehicle then
            local vData = Entity(Data.IsVehicle.ID).state.TrashData
            local vehicleId = Data.IsVehicle.ID
            while vehicleId and PlayerData.GetTrashbag do
                local Sleep = 1000

                local plateCoords = GetWorldPositionOfEntityBone(vehicleId, GetEntityBoneIndexByName(vehicleId, "platelight"))
                local distance = #(plateCoords - GetEntityCoords(PlayerPedId()))
                if distance < 10 then
                    if distance < 1.5 then
                        if IsControlPressed(0, Config.Keys.Garbage.Throw) then

                            if GetVehicleDoorAngleRatio(vehicleId, 5) > 0.0 then
                                local ped, entity, coords = lib.getClosestPlayer(GetEntityCoords(PlayerPedId()), 1.5, false)
                                if ped ~= nil or entity ~= nil or coords ~= nil then
                                    vlib:Notify(playerId, 6000, 'error', 'Vui lòng thử lại...', 'Hiện tại đang có người đang có ý định chất rác lên xe này, nên bạn không thể chất ngay bây giờ.')
                                    Wait(2000)
                                else
                                    vData = Entity(Data.IsVehicle.ID).state.TrashData
                                    dict, clip = 'anim@heists@narcotics@trash', 'throw_b'
                                    ESX.Streaming.RequestAnimDict(dict)
                                    ClearPedTasksImmediately(PlayerPedId())
                                    
                                    TaskPlayAnim(PlayerPedId(), dict, clip, 1.0, -1.0,-1,2, 0, false, false, false)
                                    Citizen.Wait(600)
                                    DeleteObject(PlayerData.PropTrashbag)
                                    Citizen.Wait(1000)
                                    ClearPedTasks(PlayerPedId())
                                    -- SetVehicleDoorShut(vehicleId, 5, false)
                                    
                                    if not vData.Weight then
                                        vData.Weight = 0
                                    end

                                    if vData.Weight < Config.Job.Vehicle.Weight then
                                        PlayerData.GetTrashbag = false

                                        for i, v in pairs(Config.Job.Vehicle.Garbage) do
                                            if not vData.Garbage[i] then
                                                vData.Garbage[i] = {}
                                            end
                                        end
                    
                                        if not vData.Weight then
                                            vData.Weight = Config.Job.Vehicle.Weight
                                        end
    
                                        table.insert(vData.Garbage['Trashbag'], {Weight = WeightRandom})
    
                                        if vData.Weight + WeightRandom > Config.Job.Vehicle.Weight then
                                            vData.Weight = Config.Job.Vehicle.Weight
                                        else
                                            vData.Weight += WeightRandom
                                        end
    
                                        TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', vData)
                                        
                                        -- SetVehicleDoorShut(vehicleId, 5, false)
                                        exports['vteam_2dtext']:Show2DText(('~r~-1 Trashbag (%sg)'):format(WeightRandom))
                                        TriggerNetEvent('GarbageCollector:server:UpdateGarbage', vData.Zone)
                                    else
                                        vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', Languages('THERE_IS_NO_MORE_STORAGE_SPACE_TITLE'), Languages('THERE_IS_NO_MORE_STORAGE_SPACE_CONTENT'))
                                    vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'hint', Languages('HINT_GO_GARBAGE_CLASSIFY_TITLE'), Languages('HINT_GO_GARBAGE_CLASSIFY_CONTENT'))
                                    end
                                    break
                                end
                            else
                                vlib:Notify(playerId, 6000, 'error', 'Không thể chất rác', 'Cốp xe rác phải được mở ra trước khi bạn bỏ rác vào bên trong.')
                                Wait(2000)
                            end
                        end
                    end
                    DrawMarker(0, plateCoords + vector3(0.0,0.0,0.5), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 31, 161, 48, 255, true, false, 2, true, false, false, false)
                    Sleep = 5
                end

                Wait(Sleep)
            end
        end
    end
end

if Config.Classify.Enable then
    Citizen.CreateThread(function()
        while true do
            local Sleep = 2000

            local Data = LocalPlayer.state.GarbageCollector
            if Data then
                if Data.IsVehicle then
                    local vData = Entity(Data.IsVehicle.ID).state.TrashData
                    local vehicleId = Data.IsVehicle.ID
                    if vData then
                        local pCoords = GetEntityCoords(PlayerPedId())
                        local distance1 = #(pCoords - Config.Classify.Coords)
                        if vData.Weight then                                    
                            if vData.Weight > 0 and not vData.Classify then -- and not vData.Classify
                                if distance1 < 20 then
                                    Draw3DText(Config.Classify.Coords, 255, 0.4, '~w~Hay ~y~lay rac tu tren xe~w~ va ~y~dem len nha may~w~ ben canh de phan loai')
                                    DrawMarker(1, Config.Classify.Coords - vector3(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 2.0, 2.0, 1.0, 253, 216, 5, 150, false, false, 2, false, false, false, false)

                                    local newSleep = nil
                                    
                                    local plateCoords = GetWorldPositionOfEntityBone(vehicleId, GetEntityBoneIndexByName(vehicleId, "platelight"))
                                    if #(plateCoords - GetEntityCoords(PlayerPedId())) < 10 then
                                        if #(plateCoords - GetEntityCoords(PlayerPedId())) < 2.0 then

                                            if IsControlPressed(0, Config.Keys.Garbage.TakeTrashbag) then

                                                if GetVehicleDoorAngleRatio(vehicleId, 5) > 0.0 then
                                                    local PlayerPed, Entity, Coords = lib.getClosestPlayer(GetEntityCoords(PlayerPedId()), 2.0, false)
                                                    if PlayerPed ~= nil or Entity ~= nil or Coords ~= nil then
                                                        vlib:Notify(playerId, 6000, 'error', 'Vui lòng thử lại...', 'Hiện tại đang có người đang có ý định lấy rác lên xe này, nên bạn không thể lấy ngay bây giờ.')
                                                        newSleep = 2000
                                                    else
                                                        TakeTrashBag()
                                                        
                                                    end
                                                else
                                                    vlib:Notify(playerId, 6000, 'error', 'Không thể lấy rác', 'Cốp xe rác phải được mở ra trước nếu bạn muốn lấy rác ra.')
                                                    newSleep = 2000
                                                end

                                            end
                                        end
                                        DrawMarker(0, plateCoords + vector3(0.0,0.0,0.5), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 31, 161, 48, 255, true, false, 2, true, false, false, false)
                                    end
                                    Sleep = newSleep or 1
                                end
                            else
                                if vData.Classify then
                                    local ClassifyParking = #(pCoords - Config.Classify.Coords)
                                    local ClassifyOutside = #(pCoords - Config.Classify.CoordsOutside)

                                    if ClassifyParking < 20 then
                                        Draw3DText(Config.Classify.Coords, 255, 0.4, '~w~Hay di chuyen ra ~g~khu vuc phia sau nha may~w~ de lay rac phan loai')
                                        Sleep = 1
                                    end
                                    if ClassifyOutside < 20 and not vData.Disposal then
                                        
                                        DrawMarker(1, Config.Classify.CoordsOutside - vector3(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 2.0, 2.0, 2.0, 102, 209, 149, 150, false, false, 2, false, false, false, false)

                                        if GetVehiclePedIsIn(PlayerPedId(), false) == vehicleId then
                                            if GetPedInVehicleSeat(GetVehiclePedIsIn(PlayerPedId()), -1) == PlayerPedId() then
                                                Draw3DText(Config.Classify.CoordsOutside, 255, 0.4, '~w~Bam phim ~g~[E]~w~ de tien hanh lay rac phan loai')
                                                if ClassifyOutside < 3 then
                                                    if IsControlPressed(0, Config.Keys.Garbage.Disposal) then
                                                        StartDisposal()
                                                    end
                                                end
                                            end
                                        end
                                        Sleep = 1
                                    end
                                end
                            end
                        end
                    end
                end
            end

            Wait(Sleep)
        end
    end)
end

function TakeTrashBag()
    if PlayerData.GetTrashbag then
        return vlib:Notify(playerId, 6000, 'error', 'Bạn đang có bao rác trên tay', 'Nếu không đúng hãy sử dụng /gcbag để hỗ trợ loại bỏ.')
    end

    if ZoneBlips then
        RemoveBlip(ZoneBlips)
    end

    if not PlayerData.GetTrashbag then

        local dict, clip = "mini@repair", "fixing_a_ped"
        ESX.Streaming.RequestAnimDict(dict)
        ClearPedTasksImmediately(PlayerPedId())
        TaskPlayAnim(PlayerPedId(), dict, clip, 1.0, -1.0,-1,1, 0, false, false, false)
        Wait(2000)
        ClearPedTasks(PlayerPedId())

        local count = false
        local Data  = LocalPlayer.state.GarbageCollector

        local vehicleId = Data.IsVehicle.ID
        local vData = Entity(vehicleId).state.TrashData
        -- local TrashBagData
        for i, v in pairs(vData.Garbage['Trashbag']) do
            if v.Weight then
                count = true
                PlayerData.TrashBagWeight = v.Weight
                table.remove(vData.Garbage['Trashbag'], i)
                break
            end
        end

        if count then
            dict, clip = 'anim@heists@narcotics@trash', 'walk'
            ESX.Streaming.RequestAnimDict(dict)
            lib.requestModel(Config.Job.Props['Trashbag'].model, 100)
    
            PlayerData.PropTrashbag = CreateObject(GetHashKey(Config.Job.Props['Trashbag'].model), 0, 0, 0, true, true, true)
        
            local offset = Config.Job.Props['Trashbag'].offset
            AttachEntityToEntity(PlayerData.PropTrashbag, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), Config.Job.Props['Trashbag'].bone), offset.x, offset.y, offset.z, offset.rx, offset.ry, offset.rz, true, true, false, true, 1, true)
            TaskPlayAnim(PlayerPedId(), dict, clip, 1.0, -1.0,-1,49,0,0, 0,0)


            vData.Weight -= PlayerData.TrashBagWeight
            Data  = LocalPlayer.state.GarbageCollector
            TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)

            ExecuteCommand(('ame lay tren xe mot bao rac %sg'):format(PlayerData.TrashBagWeight))
            PlayerData.GetTrashbag = true
            ClassifyCheckGarbage()
            if Data.IsVehicle then
                while PlayerData.GetTrashbag do
                    local Sleep = 1000

                    local distance = #(GetEntityCoords(PlayerPedId()) - Config.Classify.CoordsInside)

                    if distance < 15 and not PlayerData.Classify then
                        local newSleep = nil
                        Draw3DText(Config.Classify.CoordsInside, 255, 0.4, '~w~Bam ~y~[E]~w~ de phan loai rac~w~')
                        DrawMarker(1, Config.Classify.CoordsInside - vector3(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 253, 216, 5, 150, false, false, 2, false, false, false, false)

                        if distance < 3 and IsControlPressed(0, Config.Keys.Garbage.Classify) then
                            local PlayerPed, Entity, Coords = lib.getClosestPlayer(GetEntityCoords(PlayerPedId()), 2.0, false)
                            if PlayerPed ~= nil or Entity ~= nil or Coords ~= nil then
                                vlib:Notify(playerId, 6000, 'error', 'Vui lòng thử lại...', 'Hiện tại đang có người đang tiến hành phân loại rác, nên bạn không thể thực hiện ngay bây giờ.')
                                newSleep = 2000
                            else
                                GarbageClassify(PlayerData.TrashBagWeight)
                            end
                        end

                        Sleep = newSleep or 1
                    end


                    Wait(Sleep)
                end
            end
        end
    end
end

function ClassifyCheckGarbage()
    local gData = true
    local Data  = LocalPlayer.state.GarbageCollector
    local vData = Entity(Data.IsVehicle.ID).state.TrashData
    if json.encode(vData.Garbage['Trashbag']) ~= '[]' then
        gData = false
    end

    if gData then
        vData.Classify = true
        -- Entity(Data.IsVehicle.ID).state:set('TrashData', vData, true)
        TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', vData)
    end
end

function GarbageClassify(weight)
    exports['vteam_2dtext']:Show2DText(('~r~-1 Trashbag (%sg)'):format(weight))
    if lib.progressCircle({
        duration = 1500,
        position = 'bottom',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
        },
        anim = {
            dict = 'mini@repair',
            clip = 'fixing_a_ped'
        },
    }) then
        PlayerData.GetTrashbag = false
        PlayerData.TrashBagWeight = 0
        DeleteObject(PlayerData.PropTrashbag)
        local GarbageClassify = GenerateGarbage(weight)
        if GarbageClassify.Weight > 0 then
            local Data  = LocalPlayer.state.GarbageCollector
            local vData = Entity(Data.IsVehicle.ID).state.TrashData
            local vehicleId = Data.IsVehicle.ID

            table.insert(vData.Garbage[GarbageClassify.Garbage], { weight = GarbageClassify.Weight })
            TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)
            exports['vteam_2dtext']:Show2DText(('~g~+%sg %s Garbage'):format(GarbageClassify.Weight, GarbageClassify.Garbage))
            -- vlib:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~g~+%sg %s Garbage'):format(GarbageClassify.Weight, GarbageClassify.Garbage))
            ClassifyCheckGarbage()
            Wait(3000)
            local GarbageData = GetGarbageData(1, vehicleId)
            -- vlib:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~s~[Total] Recycling: ~w~%s~s~ | Organic: ~w~%s~s~ | Inorganic: ~w~%s~s~'):format(GarbageData['Recycling'].Weight, GarbageData['Organic'].Weight, GarbageData['Inorganic'].Weight))

            local content = ('Đã đưa 1 Trashbag (%sg) vào kho phân loại.\n\
                            - %sg/%s sau đó đã Random và nhận được %sg %s Garbage\n\
                            [Total] Recycling: %sg | Organic: %sg | Inorganic: %sg'):format(weight, weight, Config.Classify.GarbageRate, GarbageClassify.Weight, GarbageClassify.Garbage, GarbageData['Recycling'].Weight, GarbageData['Organic'].Weight, GarbageData['Inorganic'].Weight)
            SendDiscordLog('yellow', ('(%s) %s đã phân loại rác'):format(Data.IsVehicle.Plate, LocalPlayer.state.playerName), content)

        end
    end
end

function StartDisposal()
    if lib.progressBar({
        duration = 5000,
        label = 'Tiến hành lấy rác phân loại',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
        },
    }) then
        local Data  = LocalPlayer.state.GarbageCollector
        local vData = Entity(Data.IsVehicle.ID).state.TrashData

        vData.Classify = false
        vData.Disposal = true

        TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', vData)
        vlib:Notify(playerId, 6000, 'success', 'Đã lấy rác phân loại', 'Hãy đi đến khu xử lý rác và xử lý số rác trên phương tiện này.')
    end
end

if Config.Disposal.Enable then
    Citizen.CreateThread(function()
        while true do
            local Sleep = 2000

            local Data = LocalPlayer.state.GarbageCollector
            if Data then
                if Data.IsVehicle then
                    local vehicleId = Data.IsVehicle.ID
                    local vData = Entity(vehicleId).state.TrashData
                    if vData then
                        if vData.Disposal then
                            local pCoords = GetEntityCoords(PlayerPedId())
                            for i, v in pairs(Config.Disposal.Data) do

                                local distance = #(pCoords - v.Coords)
                                if distance < 50 then
                                    DrawMarker(1, v.Coords-vec3(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 2.0, v.RGB[1], v.RGB[2], v.RGB[3], 150, false, false, 2, false, false, false, false)

                                    if GetVehiclePedIsIn(PlayerPedId(), false) == vehicleId then
                                        if GetPedInVehicleSeat(GetVehiclePedIsIn(PlayerPedId()), -1) == PlayerPedId() then
                                            if distance < 10 then
                                            Draw3DText(v.Coords, 255, 0.4, v.Text)
                                            end
                                            if distance < 5 then
                                                if IsControlPressed(0, Config.Keys.Garbage.Disposal) then
                                                    DisposalTrash(i)
                                                    Wait(2000)
                                                end
                                            end
                                        end
                                    end
                
                                    Sleep = 1
                                end
                            end
                        end
                            
                    end
                end
            end

            Wait(Sleep)
        end
    end)
end

function DisposalTrash(gtype)
    local Data = LocalPlayer.state.GarbageCollector
    if Data.IsVehicle then
        local vehicleId = Data.IsVehicle.ID
        local vData = Entity(vehicleId).state.TrashData
        local GarbageData = GetGarbageData(1, vehicleId)

        local Price = Config.Disposal.Data[gtype].Price
        if GarbageData[gtype].Weight > 0 then
            if lib.progressCircle({
                duration = Config.Disposal.Data[gtype].ProgressTime,
                position = 'bottom',
                useWhileDead = false,
                canCancel = true,
                disable = {
                    car = true,
                    move = true,
                },
            }) then
                if Data.Party.ID ~= '' then
                    local response = lib.callback.await('GarbageCollector:callback:GetMemberFromParty', source, Data.Party.ID)

                    local members = ('1. %s\n'):format(LocalPlayer.state.playerName)
                    local price = math.floor((GarbageData[gtype].Weight*Price))
                    local count = 0
                    if #response > 0 then
                        for i, v in pairs(response) do
                            members = ('%s%d. %s\n'):format(members, i+1, v.pName)
                            count = i+1
                        end
                    else
                        count = 1
                    end
                    
                    local bonus = ''
                    for i, v in pairs(Config.PartyBonus) do
                        if tonumber(v.partyCount) == tonumber(count) then
                            bonus = ('\nNhóm bạn có %s người nên được hưởng Bonus %s%% ($%s), tổng số tiền hiện tại: $%s.'):format(count, v.rate, price*v.rate, price+(price*v.rate))
                            price = price+(price*v.rate)
                        end
                    end

                    local alert = lib.alertDialog({
                        header = ('Xử lý %s Garbage'):format(gtype),
                        content = ('Tổng số tiền nhận được: $%s\n%s\n\n Số tiền được chia ra cho %s người trong nhóm:\n\n%s\n\nTổng số tiền mỗi người sẽ nhận được là: $%s.'):format(math.floor(GarbageData[gtype].Weight*Price), bonus, #response+1, members, math.floor(price/count)),
                        centered = true,
                        cancel = false,
                        labels = {
                            confirm = 'Xác nhận',
                        }
                    })
                    if type(math.floor(price/count)) ~= 'number' then
                        return print('Có lỗi xảy ra, #ERROR-2: Hãy liên hệ Developer để tiến hành kiểm tra & xử lý lỗi này.')
                    end
                    if alert then
                        if type(math.floor(price/count)) ~= 'number' then
                            return print('Có lỗi xảy ra, #ERROR-1: Hãy liên hệ Developer để tiến hành kiểm tra & xử lý lỗi này.')
                        end
                        TriggerNetEvent('GarbageCollector:server:SetPartyCash', Data.Party.ID, math.floor(price/count))
                        Wait(4000)
                        Rework(vehicleId)

                        local content = ('%s đã tiến hành xử lý rác %s (%sg).\n\
                                        Tổng số tiền nhận được: $%s\n%s\n\n Số tiền được chia ra cho %s người trong nhóm:\n%s\nTổng số tiền mỗi người sẽ nhận được là: $%s.'):format(Data.IsVehicle.Plate, gtype, GarbageData[gtype].Weight, math.floor(GarbageData[gtype].Weight*Price), bonus, #response+1, members, math.floor(price/count))
                        SendDiscordLog('yellow', ('(%s) %s đã xử lý rác %s'):format(Data.IsVehicle.Plate, LocalPlayer.state.playerName, gtype), content)
                    end
                else
                    if type(math.floor(GarbageData[gtype].Weight*Price)) ~= 'number' then
                        return print('Có lỗi xảy ra, #ERROR-3: Hãy liên hệ Developer để tiến hành kiểm tra & xử lý lỗi này.')
                    end
                    exports['core_function']:GivePlayerCash(playerId, math.floor(GarbageData[gtype].Weight*Price) or 1)
                    vlib:Notify(playerId, 10000, 'success', 'Xử lý rác thành công', ('Hiện tại bạn đã xử lý thành công %sg %s Garbage và nhận được $%s.'):format(GarbageData[gtype].Weight, gtype, math.floor(GarbageData[gtype].Weight*Price)))

                    local content = ('%s đã tiến hành xử lý rác %s (%sg).\n\
                                    Tổng số tiền nhận được: $%s'):format(Data.IsVehicle.Plate, gtype, GarbageData[gtype].Weight, math.floor(GarbageData[gtype].Weight*Price))
                    SendDiscordLog('yellow', ('(%s) %s đã xử lý rác %s'):format(Data.IsVehicle.Plate, LocalPlayer.state.playerName, gtype), content)
                    Wait(4000)
                    Rework(vehicleId)
                end
                vData.Garbage[gtype] = {}
                TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)
            end
        else
            vlib:Notify(playerId, 6000, 'error', 'Thao tác không thành công', ('Hiện tại %s Garbage trên phương tiện của bạn không có để tiến hành xử lý.'):format(gtype))
            Rework(vehicleId)
        end
    end
end

function Rework(vehicleId)
    local GarbageData = GetGarbageData(1, vehicleId)
    local GarbageAvailable = 0
    local GarbageCount = 0
    for i, v in pairs(GarbageData) do
        GarbageCount += 1
        if v.Weight <= 0 then
            GarbageAvailable += 1
        end
    end
    
    if GarbageAvailable == GarbageCount then
        Data = LocalPlayer.state.GarbageCollector
        Data.Zone = lib.callback.await('GarbageCollector:callback:GetZoneAvailable')
        Data.Garbage = {
            ['Trashbag']  = {},
            ['Recycling'] = {{Weight = 0}},
            ['Organic']   = {{Weight = 0}},
            ['Inorganic'] = {{Weight = 0}},
        }
        Data.Weight = 0
        Data.Classify = false
        Data.Disposal = false
        TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', Data)

        RemoveBlip(ZoneBlips)
        RemoveBlips(3)
        SetVehicleGarbageZone(true)

        vlib:Notify(playerId, 10000, 'hint', 'Tiếp tục công việc', 'Hệ thống đã kiểm tra thấy bạn đã phân loại hết toàn bộ rác, hãy tiếp tục công việc của bạn ở địa điểm tiếp theo trên bản đồ.')
    end

end

-- RegisterCommand('resetdata', function(source)
--     local Data  = LocalPlayer.state.GarbageCollector
--     local vData = Entity(Data.IsVehicle.ID).state.TrashData
--     local vehicleId = Data.IsVehicle.ID

--     -- print(#vData.Garbage['Inorganic'])
--     -- table.insert(vData.Garbage['Inorganic'], #vData.Garbage['Inorganic']+1, { Weight = 100 })
--     -- TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(vehicleId), 'TrashData', vData)

--     -- Wait(5000)
--     print(json.encode(Entity(vehicleId).state.TrashData))
-- end)

-- RegisterCommand('setdata', function()
--     local Data = LocalPlayer.state.GarbageCollector
--     local vData = Entity(Data.IsVehicle.ID).state.TrashData

--     local WeightRandom = math.random(500, 1000)
--     table.insert(vData.Garbage['Trashbag'], {Weight = WeightRandom})
--     -- vData.Garbage['Trashbag'] = {}
--     -- vData.Weight = 0
--     -- vData.Disposal = true
--     -- vData.Classify = true
--     if vData.Weight + WeightRandom > Config.Job.Vehicle.Weight then
--         vData.Weight = Config.Job.Vehicle.Weight
--     else
--         vData.Weight += WeightRandom
--     end

--     TriggerNetEvent('GarbageCollector:server:SetEntityStatebag', VehToNet(Data.IsVehicle.ID), 'TrashData', vData)

-- end)

RegisterCommand('gcdebug', function()
    print('-----------------------------------------------------------------')
    print(('Main Entity Garbage Collector: %s'):format(NPC))
    print(('Vehicle Blip: %s - Zone Blip: %s'):format(VehicleBlip, ZoneBlips))
    print('[Player Data]')
    print(('> Trashbag On Hand? (Results: %s)'):format(PlayerData.GetTrashbag))
    print(('> Trashbag Weight? (Results: %s)'):format(PlayerData.TrashBagWeight))
    print(('> Đang Classsify? (Results: %s)'):format(PlayerData.Classify))
    TriggerEvent('GarbageCollector:client:BlipDebug')
    print('-----------------------------------------------------------------')
end)

RegisterCommand('gcblip', function()
    RemoveBlips(4)
end)

RegisterCommand('gcbag', function()
    PlayerData.GetTrashbag = false
    PlayerData.TrashBagWeight  = 0
    DeleteObject(PlayerData.PropTrashbag)
end)