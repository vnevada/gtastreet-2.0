RegisterNUICallback("nui:hideFrame", function(data, cb)
    SetNuiFocus(false, false)
    if not data then
        Client.Functions.SendReactMessage("ui:setVisible", false)
    end
    Client.Functions.SendReactMessage("ui:setRouter", "home")
    cb(true)
end)

RegisterNUICallback("nui:purchaseApartmentRoom", function(data, cb)
    local roomId = data.roomId
    local rentDay = data.rentDay
    Client.Functions.PurchaseRoom(roomId, rentDay)
    cb(true)
end)

RegisterNUICallback("nui:changeRoomWallColor", function(colorId, cb)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:ChangeRoomWallColor", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
        cb(true)
    end, colorId, Client.Player.inApartment, Client.Player.inRoom.room_id)
end)

RegisterNUICallback("nui:exitRoom", function(data, cb)
    Client.Functions.ExitRoom()
    cb(true)
end)

RegisterNUICallback("nui:exitRoomRemote", function(data, cb)
    Client.Functions.ExitRoomRemote(data.apartmentId, data.roomId)
    cb(true)
end)

RegisterNUICallback("nui:givePermUser", function(target, cb)
    Client.Functions.GivePermUser(target)
    cb(true)
end)

RegisterNUICallback("nui:deletePermUser", function(targetIdentity, cb)
    Client.Functions.DeletePermUser(targetIdentity)
    cb(true)
end)

RegisterNUICallback("nui:authorizeUser", function(targetIdentity, cb)
    Client.Functions.AuthorizeUser(targetIdentity)
    cb(true)
end)

RegisterNUICallback("nui:updateRoomLights", function(state, cb)
    Client.Functions.UpdateRoomLights(state)
    cb(true)
end)

RegisterNUICallback("nui:openDecorationMode", function(_, cb)
    if Config.Furniture.Enabled and Client.Player.inRoom.guest then
        Client.Functions.OpenedDecorationMode()
        Client.Functions.SendReactMessage("ui:setRouter", "furniture")
    end
    cb(true)
end)

RegisterNUICallback("nui:closeDecorationMode", function(_, cb)
    Client.Functions.PlaceLastSelectedFurniture()
    Client.Functions.ClosedDecorationMode()
    SetNuiFocus(false, false)
    Client.Functions.SendReactMessage("ui:setVisible", false)
    Client.Functions.SendReactMessage("ui:setRouter", "home")
    cb(true)
end)

RegisterNUICallback("nui:openCameras", function(_, cb)
    if Config.CCTV.Enabled then
        Client.Functions.SendReactMessage("ui:setVisible", false)
        if not Client.Player.inCameraMode then
            Client.Functions.OpenCameraMode()
        end
    end
    cb(true)
end)

RegisterNUICallback("nui:updateMovementSpeed", function(value, cb)
    Config.Furniture.MovementSpeed = value
    cb(true)
end)

RegisterNUICallback("nui:updateMovementRotation", function(value, cb)
    Config.Furniture.RotationSpeed = value
    cb(true)
end)

RegisterNUICallback("nui:updateObjectSize", function(value, cb)
    if Client.Player.previewObject and DoesEntityExist(Client.Player.previewObject) then
        local forward, right, _, position = GetEntityMatrix(Client.Player.previewObject)
        local up = { x = Client.Player._pObjScale.x, y = Client.Player._pObjScale.y, z = Client.Player._pObjScale.z }
        local newUpTemp = vec3(up.x * value, up.y * value, up.z * value)
        SetEntityMatrix(Client.Player.previewObject, forward, right, newUpTemp, position)
    end
    cb(true)
end)

RegisterNUICallback("nui:buyNewFurniture", function(furniture, cb)
    Client.Functions.BuyNewFurniture(furniture)
    cb(true)
end)

RegisterNUICallback("nui:previewFurniture", function(furniture, cb)
    Client.Functions.PreviewFurniture(furniture)
    cb(true)
end)

RegisterNUICallback("nui:reSellFurniture", function(furniture, cb)
    Client.Functions.ReSellFurniture(furniture)
    cb(true)
end)

RegisterNUICallback("nui:ownedFurniturePlaceGround", function(data, cb)
    Client.Functions.OwnedFurniturePlaceGround(data.furniture, data.selectedCategory)
    cb(true)
end)

RegisterNUICallback("nui:ownedFurniturePutInStorage", function(furniture, cb)
    Client.Functions.OwnedFurniturePutInStorage(furniture)
    cb(true)
end)

RegisterNUICallback("nui:ownedFurnitureEdit", function(data, cb)
    Client.Functions.OwnedFurnitureEdit(data.furniture, data.selectedCategory)
    cb(true)
end)

RegisterNUICallback("nui:setNuiFocusToFalse", function(data, cb)
    if Client.Player.inDecorationMode then
        SetNuiFocus(false, false)
    end
    cb(true)
end)

RegisterNUICallback("nui:openCustomApp", function(app, cb)
    local resource = "0r-" .. app
    if Utils.Functions.HasResource(resource) then
        SetNuiFocus(false, false)
        Client.Functions.SendReactMessage("ui:setVisible", false)
        exports[resource]:OpenApp()
        cb(true)
        return
    end
    cb(false)
end)

RegisterNUICallback("nui:elevatorMove", function(floor, cb)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:MoveElevator", function(result)
        if result.onMove then
            Client.Functions.SendNotify(_t("game.elevator_already_move"), "info")
        else
            Client.Functions.SendNotify(_t("game.elevator_on_move"), "success", 2500)
            Client.Functions.SendReactMessage("ui:setVisible", false)
            Client.Functions.SendReactMessage("ui:setRouter", "home")
            SetNuiFocus(false, false)
        end
        cb(true)
    end, Client.Player.inApartment, floor)
end)
