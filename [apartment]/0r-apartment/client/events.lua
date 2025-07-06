--[[ Core Events ]]
AddEventHandler("onResourceStart", function(resource)
    if resource == GetCurrentResourceName() then
        Wait(1000)
        Client.Functions.StartCore()
    end
end)
AddEventHandler("onResourceStop", function(resource)
    if resource == GetCurrentResourceName() then
        Client.Functions.StopCore()
    end
end)

--[[ Custom Events ]]
RegisterNetEvent("0r-apartment:Client:HandleCallback", function(key, ...)
    if Client.Callbacks[key] then
        Client.Callbacks[key](...)
        Client.Callbacks[key] = nil
    end
end)

RegisterNetEvent("0r-apartment:Client:OpenTablet", function()
    Client.Functions.OpenTablet()
end)

RegisterNetEvent("0r-apartment:Client:OnPlayerIntoApartmentCorridor", function(apartmentId)
    Client.Player.inApartment = apartmentId
    Client.Functions.SetRoomLights(false)
    Client.Functions.SetCorridorTint(apartmentId)
    Client.Functions.Thread_IntoCorridor()
end)

RegisterNetEvent("0r-apartment:Client:OnPlayerIntoRoom", function(inRoom)
    Client.Player.inRoom = inRoom
    Client.Functions.DeleteCorridorDoorTargets()
    Client.Functions.SendReactMessage("ui:setInRoom", inRoom)
    Client.Functions.SpawnRoomFurnitures()
    local lights = inRoom?.options?.lights or false
    local tint = inRoom?.options?.tint or false
    if tint then
        ExecuteCommand("tint_apart_room " .. tint)
    end
    Client.Functions.RoomFrameworkSync(true)
    Client.Functions.RoomLightClockSync()
    if Config.InteriorHotelRoom.dynamicLightsEnteringRoom then
        Client.Functions.SetRoomLights(not inRoom.options.lights)
    else
        Client.Functions.SetRoomLights(false)
    end
    Client.Functions.Thread_IntoRoom()
    DoScreenFadeIn(0)
end)

RegisterNetEvent("0r-apartment:Client:OnPlayerLeaveRoom", function()
    Client.Player.inRoom = nil
    Client.Functions.RoomFrameworkSync(false)
    Client.Functions.SendReactMessage("ui:setInRoom", false)
    Client.Functions.DeleteObjects()
    Client.Functions.SetRoomLights(false)
    Client.Functions.Thread_IntoCorridor()
end)

RegisterNetEvent("0r-apartment:Client:OnPlayerLeaveApartment", function()
    Client.Player.inApartment = nil
    Client.Player.inRoom = nil
end)

RegisterNetEvent("0r-apartment:Client:OnCreatedElevator", function(state)
    Client.ApartmentElevator.netId = state.netId
    Client.ApartmentElevator.onMove = state.onMove
    Client.ApartmentElevator.floor = state.floor
    Client.Functions.DeleteElevatorTargets()
    Client.Functions.CreateElevatorCallTargets()
    Client.Functions.CreateElevatorInTargets()
end)

RegisterNetEvent("0r-apartment:Client:SetElevatorState", function(state)
    Client.ApartmentElevator.netId = state.netId
    Client.ApartmentElevator.onMove = state.onMove
    Client.ApartmentElevator.floor = state.floor
end)

RegisterNetEvent("0r-apartment:Client:OnGivedPermToPlayer", function()
    Client.Functions.SendNotify(_t("game.gived_perm_to_player"), "success")
end)

RegisterNetEvent("0r-apartment:Client:OnDeletedPermToPlayer", function()
    Client.Functions.SendNotify(_t("game.deleted_perm_to_player"), "success")
end)

RegisterNetEvent("0r-apartment:Client:OnToggleAuthToPlayer", function(newAuth)
    local notify = newAuth and _t("game.gived_auth_to_player") or _t("game.deleted_auth_to_player")
    Client.Functions.SendNotify(notify, "success")
end)

RegisterNetEvent("0r-apartment:Client:OnUpdateRoomOptions", function(inRoom)
    Client.Player.inRoom = inRoom
    Client.Functions.SendReactMessage("ui:setInRoom", inRoom)
    Client.Functions.RoomLightClockSync()
end)

RegisterNetEvent("0r-apartment:Client:PlaceFurniture", function(index, model, pos, rot, up, category)
    if not Utils.Functions.RequestModel(model) then return end
    local createdObject = CreateObject(model, pos.x, pos.y, pos.z, false, false, false)
    if createdObject ~= 0 then
        local forward, right, _, at = GetEntityMatrix(createdObject)
        SetEntityMatrix(createdObject, forward, right, up, at)
        SetEntityRotation(createdObject, rot.x, rot.y, rot.z)
        SetEntityAsMissionEntity(createdObject, true, true)
        SetEntityCollision(createdObject, false, true)
        SetEntityCompletelyDisableCollision(createdObject, true)
        FreezeEntityPosition(createdObject, true)
        if Config.Furniture.Items[category] then
            if Config.Furniture.Items[category].placeOnGround then
                PlaceObjectOnGroundProperly(createdObject)
            end
        end
        SetModelAsNoLongerNeeded(model)
        table.insert(Client.Player.createdFurnitures, {
            index = index,
            isPlaced = true,
            objectId = createdObject,
            model = model,
            pos = pos,
            rot = rot,
            up = up
        })
    end
end)

RegisterNetEvent("0r-apartment:Client:FurniturePutInStorage", function(fIndex)
    for key, value in pairs(Client.Player.createdFurnitures) do
        if value.index == fIndex then
            local obj = value.objectId
            if DoesEntityExist(obj) then
                DeleteEntity(obj)
            end
            table.remove(Client.Player.createdFurnitures, key)
            break
        end
    end
end)

RegisterNetEvent("0r-apartment:Client:OnUpdateSoldRooms", function(soldRooms)
    Client.SoldRooms = soldRooms
end)

RegisterNetEvent("0r-apartment:Client:SetPlayerRooms", function(rooms)
    Client.Player.rooms = rooms
    Client.Functions.SendReactMessage("ui:setPlayerRooms", rooms)
end)

RegisterNetEvent("0r-apartment:Client:SetRoomLights", function(state)
    Client.Functions.SetRoomLights(not state)
end)

RegisterNetEvent("0r-apartment:Client:SetRoomWallColor", function(color)
    ExecuteCommand("tint_apart_room " .. color)
end)

RegisterNetEvent("0r-apartment:Client:MoveElevator", function(floor)
    if NetworkDoesEntityExistWithNetworkId(Client.ApartmentElevator.netId) then
        TriggerServerEvent("0r-apartment:Server:SetElevatorState", Client.Player.inApartment, true, nil)
        CreateThread(function()
            local object = NetToEnt(Client.ApartmentElevator.netId)
            NetworkRequestControlOfEntity(object)
            local entityCoords = GetEntityCoords(object)
            local targetCoords = Config.Elevator.coords.stops[floor]
            local attemptCount = 0
            while Client.Player.inApartment and not Client.Player.inRoom and #(entityCoords - targetCoords) > 0.02 do
                if NetworkDoesEntityExistWithNetworkId(Client.ApartmentElevator.netId) then
                    object = NetToEnt(Client.ApartmentElevator.netId)
                    NetworkRequestControlOfEntity(object)
                    if entityCoords.z < targetCoords.z then
                        SetEntityCoords(object, GetOffsetFromEntityInWorldCoords(object, 0.0, 0.0, 0.02))
                    else
                        SetEntityCoords(object, GetOffsetFromEntityInWorldCoords(object, 0.0, 0.0, -0.02))
                    end
                    entityCoords = GetEntityCoords(object)
                    Wait(16)
                else
                    attemptCount = attemptCount + 1
                    if attemptCount >= 20 then
                        break
                    end
                    Wait(500)
                end
            end
            if Client.Player.inApartment and not Client.Player.inRoom then
                SetEntityCoords(object, targetCoords)
                Wait(2000)
            end
            TriggerServerEvent("0r-apartment:Server:SetElevatorState", Client.Player.inApartment, false, floor)
        end)
    end
end)

RegisterNetEvent("0r-apartment:Client:Admin:FixElevator", function(apartmentId, oldNetId)
    if Config.NoElevator then return end
    Wait(500)
    if Client.Functions.DeleteElevator() then
        print("FixElevator")
    end
    local netId = Client.Functions.CreateElevator(0)
    TriggerServerEvent("0r-apartment:Server:OnCreatedElevator", apartmentId, netId)
    Client.Functions.SendNotify("Elevator respawn", "success", 2500)
end)

exports("OpenApp", function(apartmentId)
    Client.Functions.OpenTablet(apartmentId)
end)

exports("GetPlayerOwnedRooms", function()
    return Client.Player.rooms
end)

exports("GetApartmentLabelById", function(id)
    local apartment = Config.Apartments[id]
    if not apartment then return nil end
    return apartment.label
end)

exports("TakeAnEmptyRoom", function(enterNow, rentDay, apartId)
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:TakeAnEmptyRoom", function(apartmentId, roomId)
        DoScreenFadeIn(500)
        if not roomId then
            Client.Functions.SendNotify(_t("game.no_room_available"), "error", 2500)
            return
        end
        if enterNow then
            Client.Functions.GetIntoApartmentRoom(apartmentId, roomId)
            Client.Functions.SetRoomLights(false, 1000)
        end
    end, apartId, rentDay)
end)
