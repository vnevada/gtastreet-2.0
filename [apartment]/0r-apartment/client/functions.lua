--[[ Koci ]]
Client = {
    Callbacks = {},
    Functions = {},
    Player = {
        rooms = {},
        characterName = nil,
        inApartment = nil,
        inRoom = nil,
        -- @ --
        inDecorationMode = false,
        decorationCam = nil,
        lastEditedFurniture = nil,
        previewObject = nil,
        position = vec3(0, 0, 0),
        _pObjScale = vec3(0, 0, 0),
        createdFurnitures = {},
        inCameraMode = false,
    },
    CreatedTargets = {},
    CreatedBlips = {},
    SoldRooms = {},
    ApartmentElevator = {
        netId = nil,
        onMove = false,
        floor = 0,
    }
}

--[[ Core Functions ]]
function Client.Functions.TriggerServerCallback(key, callback, ...)
    if not callback then
        callback = function() end
    end
    Client.Callbacks[key] = callback
    local event = "0r-apartment:Server:HandleCallback"
    TriggerServerEvent(event, key, ...)
end

function Client.Functions.SendReactMessage(action, data)
    SendNUIMessage({
        action = action,
        data = data
    })
end

function Client.Functions.SendNotify(title, type, duration, icon, text)
    Resmon.Lib.ShowNotify(title, type, duration, icon, text)
end

function Client.Functions.GetPlayerData()
    return Resmon.Lib.GetPlayerData()
end

function Client.Functions.IsPlayerLoaded()
    return Resmon.Lib.IsPlayerLoaded()
end

function Client.Functions.GetPlayerIdentifier()
    return Client.Functions.GetPlayerData().identifier
end

function Client.Functions.GetPlayerApartMeta()
    if not Config.MetaKeys then
        return nil, nil
    end
    local xPlayer = Client.Functions.GetPlayerData()
    local apartmentId = xPlayer.metadata?.inApartment
    local roomId = xPlayer.metadata?.inApartmentRoom
    return apartmentId, roomId
end

--[[ Apartment Functions ]]
function Client.Functions.AddZoneTarget(key, type, zoneName, zone, options, onSelect)
    local targetId = nil
    local coords = zone
    local icon = options.icon
    local label = options.label
    if Config.TargetType == "ox_target" then
        targetId = exports.ox_target:addBoxZone({
            coords = coords,
            size = vec3(1.5, 1.5, 1.5),
            options = {
                {
                    icon = icon,
                    label = label,
                    onSelect = onSelect,
                    distance = 1.5,
                },
            }
        })
    elseif Config.TargetType == "qb_target" then
        exports["qb-target"]:AddBoxZone(zoneName, coords, 1.5, 3.0, {
            name = zoneName,
            heading = -19.78,
            debugPoly = false,
            minZ = coords.z - 1.0,
            maxZ = coords.z + 1.0,
        }, {
            options = {
                {
                    icon = icon,
                    label = label,
                    action = onSelect,
                },
            },
            distance = 1.5,
        })
        targetId = zoneName
    else
        targetId = Utils.Functions.CustomTarget.AddTargetCoords(coords, 1.5, {
            icon = icon,
            label = label,
        }, onSelect)
    end
    table.insert(Client.CreatedTargets, {
        id = targetId,
        key = key,
        type = type
    })
end

-- 1) Thêm target theo MODEL + chấm dot
function Client.Functions.AddTargetModel(key, targetType, models, options, onSelect)
    local targetId = models
    local icon  = options.icon
    local label = options.label

    if Config.TargetType == "ox_target" then
        exports.ox_target:addModel(models, {{
            icon     = icon,
            label    = label,
            onSelect = onSelect,
            distance = 2.0,
        }})

        -- Nếu muốn hiện dot cho model thì bật điều kiện dưới (đang bật mặc định)
        if targetType == "model" then
            local hash = (type(models) == "table") and models[1] or models
            exports.ox_target:AddIndicatorDot({
                id      = "dot_" .. tostring(hash), -- id unique để remove sau này
                entity  = hash,                      -- model hash (hỗ trợ entity/model)
                color   = {0, 180, 255},
                size    = 0.012,
                alpha   = 200,
                zOffset = 0.95
            })
        end

    elseif Config.TargetType == "qb_target" then
        exports["qb-target"]:AddTargetModel(models, {
            options = {{ icon = icon, label = label, action = onSelect }},
            distance = 2.0,
        })
    else
        Utils.Functions.CustomTarget.AddTargetModel(models, { icon = icon, label = label }, onSelect)
    end

    table.insert(Client.CreatedTargets, { id = targetId, key = key, type = targetType })
end


-- 2) Gỡ target + gỡ dot tương ứng
function Client.Functions.RemoveTarget(id, targetType)
    if Config.TargetType == "ox_target" then
        if targetType == "model" then
            exports.ox_target:removeModel(id)

            -- gỡ dot (nếu có)
            local hash = (type(id) == "table") and id[1] or id
            exports.ox_target:RemoveIndicatorDot("dot_" .. tostring(hash))

        elseif targetType == "box" then
            exports.ox_target:removeZone(id)

            -- nếu bạn cũng tạo dot cho zone theo id, gỡ luôn:
            exports.ox_target:RemoveIndicatorDot("dot_" .. tostring(id))
        end

    elseif Config.TargetType == "qb_target" then
        if targetType == "model" then
            exports["qb-target"]:RemoveTargetModel(id)
        elseif targetType == "box" then
            exports["qb-target"]:RemoveZone(id)
        end

    else
        if targetType == "model" then
            Utils.Functions.CustomTarget.RemoveTargetModel(id)
        elseif targetType == "box" then
            Utils.Functions.CustomTarget.RemoveZone(id)
        end
    end
end

function Client.Functions.OpenDoorAnim()
    Utils.Functions.LoadAnimDict("anim@heists@keycard@")
    TaskPlayAnim(PlayerPedId(), "anim@heists@keycard@", "exit", 5.0, 1.0, -1, 16, 0, 0, 0, 0)
    Wait(500)
    ClearPedTasks(PlayerPedId())
end

function Client.Functions.AddBlipForCoord(coords, blip)
    local createdBlip = AddBlipForCoord(coords)
    SetBlipSprite(createdBlip, blip.sprite)
    SetBlipColour(createdBlip, blip.color)
    SetBlipScale(createdBlip, blip.scale)
    SetBlipAsShortRange(createdBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(blip.title)
    EndTextCommandSetBlipName(createdBlip)
end

function Client.Functions.LoadPlayerData()
    Client.Functions.TriggerServerCallback("0r-apartment:Server:LoadPlayerData", function(data)
        Client.Player.rooms = data.rooms
        Client.Player.characterName = data.characterName
        Client.Functions.SendReactMessage("ui:setPlayerProfile", {
            rooms = data.rooms,
            characterName = data.characterName
        })
    end)
end

function Client.Functions.GetSoldRooms(apartmentId)
    local apartmentId = apartmentId or Client.Player.inApartment
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetSoldRooms", function(rooms)
        if rooms then
            Client.SoldRooms = rooms
        end
    end, apartmentId)
end

function Client.Functions.SendSoldRooms(key, cb)
    local apartmentId = key or Client.Player.inApartment
    if apartmentId == nil then
        if cb then cb(false) end
        return
    end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetSoldRooms", function(rooms)
        if rooms then
            Client.SoldRooms = rooms
            Client.Functions.SendReactMessage("ui:setAvailableRooms", rooms)
            if cb then cb(true) end
        else
            if cb then cb(false) end
        end
    end, apartmentId)
end

function Client.Functions.SetupUI()
    Client.Functions.SendReactMessage("ui:setFurnitureItems", Config.Furniture.Items)
    Client.Functions.SendReactMessage("ui:setWallColors", Config.WallColors)
    Client.Functions.SendReactMessage("ui:setDefaultRooms", Config.Rooms)
    Client.Functions.SendReactMessage("ui:setLocale", locales.ui)
end

function Client.Functions.SetupApartmentsArea()
    Client.Functions.Thread_ApartmentsArea()
end

function Client.Functions.DeleteTargets()
    local entities = Client.CreatedTargets
    for _, value in pairs(entities) do
        Client.Functions.RemoveTarget(value.id, value.type)
    end
    Client.CreatedTargets = {}
end

function Client.Functions.DeleteRoomModifyTargets()
    local keypad  = GetHashKey('hei_prop_hei_keypad_01')
    local cabinet = GetHashKey('vw_prop_vw_key_cabinet_01a')
    local models  = { keypad, cabinet }

    -- dùng wrapper của bạn (map tới ox_target remove) + cleanup trực tiếp
    Client.Functions.RemoveTarget(models, "model")
    exports.ox_target:removeModel(keypad)
    exports.ox_target:removeModel(cabinet)

    -- gỡ DOT đã tạo
    exports.ox_target:RemoveIndicatorDot("tablet_keypad")

    -- dọn những target được track bằng key="modify_zone"
    local entities = Client.CreatedTargets
    for i = #entities, 1, -1 do
        local v = entities[i]
        if v.key == "modify_zone" then
            Client.Functions.RemoveTarget(v.id, v.type)
            table.remove(entities, i)
        end
    end
end



function Client.Functions.DeleteBlips()
    for _, value in pairs(Client.CreatedBlips) do
        if DoesBlipExist(value) then
            RemoveBlip(value)
        end
    end
    Client.CreatedBlips = {}
end

function Client.Functions.DeleteObjects()
    for _, value in pairs(Client.Player.createdFurnitures) do
        if value.objectId and DoesEntityExist(value.objectId) then
            DeleteEntity(value.objectId)
        end
    end
    Client.Player.createdFurnitures = {}
end

function Client.Functions.DeleteElevator()
    local netId = Client.ApartmentElevator.netId
    if netId and NetworkDoesEntityExistWithNetworkId(netId) then
        local object = NetToEnt(netId)
        NetworkRequestControlOfEntity(object)
        SetEntityAsMissionEntity(object, true, true)
        while DoesEntityExist(object) do
            NetworkRequestControlOfEntity(object)
            DeleteEntity(object)
            Wait(1)
        end
    end
    return true
end

function Client.Functions.DeleteCorridorDoorTargets()
    for i = #Client.CreatedTargets, 1, -1 do
        local value = Client.CreatedTargets[i]
        if value.key == "corridor_door" then
            Client.Functions.RemoveTarget(value.id, value.type)
            table.remove(Client.CreatedTargets, i)
        end
    end
end

function Client.Functions.OpenTablet(apartmentId, cb)
    if Client.Player.inCameraMode then return end
    Client.Functions.SetupUI()
    Client.Functions.SendSoldRooms(apartmentId, function(result)
        if not result then
            Client.Functions.SendNotify(_t("game.not_in_any_apartment"), "error")
            return
        end
        Client.Functions.SendReactMessage("ui:setVisible", true)
        SetNuiFocus(true, true)
    end)
end

function Client.Functions.CloseTablet()
    Client.Functions.SendReactMessage("ui:setVisible", false)
    SetNuiFocus(false, false)
end

function Client.Functions.OpenTabletInRoom()
    if not Client.Player.inApartment then
        return Client.Functions.SendNotify(locale("game.not_in_any_apartment"), "error")
    end
    Client.Functions.SetupUI()
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetSoldRoomDetail", function(result)
        if result then
            if not result.guest then
                Client.Functions.SendSoldRooms(Client.Player.inApartment)
            end
            Client.Functions.SendReactMessage("ui:setInRoom", result)
            Client.Functions.SendReactMessage("ui:setVisible", true)
            SetNuiFocus(true, true)
        end
    end, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.PurchaseRoom(roomId, rentDay)
    if not Client.Player.inApartment then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:PurchaseRoom", function(response)
        if not response.error then
            if GetResourceState('vTutorial'):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask('kd10') then
                exports.vTutorial:SetPlayerTask('kd10', true)
                TriggerEvent('vTutorial:client:StartTutorial')
            end
            Client.Functions.SendNotify(_t("game.room_purchased", roomId), "success")
        else
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, Client.Player.inApartment, roomId, rentDay)
end

function Client.Functions.SetCorridorTint(apartmentId)
    if Config.Apartments[apartmentId] then
        ExecuteCommand("tint_apart_corridor " .. (Config.Apartments[apartmentId].tint or 55))
    end
end

function Client.Functions.GetIntoApartmentCorridor(apartmentId)
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetIntoApartmentCorridor", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
        Wait(500)
        DoScreenFadeIn(500)
    end, apartmentId)
end

function Client.Functions.GetIntoApartmentRoom(apartmentId, roomId, goOut)
    Client.Functions.OpenDoorAnim()
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetIntoApartmentRoom", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
            if goOut then
                local coords = Config.Apartments[apartmentId].coords.enter
                TriggerServerEvent("0r-apartment:Server:SetPlayerRoutingBucket", apartmentId, coords)
            end
        end
        DoScreenFadeIn(500)
    end, apartmentId, roomId)
end

function Client.Functions.LeaveApartmentRoom(apartmentId, roomId)
    Client.Functions.OpenDoorAnim()
    SetRainLevel(-1)
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    Client.Functions.DeleteObjects()
    TriggerServerEvent("0r-apartment:Server:LeaveApartmentRoom", apartmentId, roomId)
    Wait(1000)
    DoScreenFadeIn(500)
end

function Client.Functions.UnauthorizedEntry(apartmentId, roomId)
    local item = Config.UnauthorizedEntryIntoRooms.item
    Client.Functions.TriggerServerCallback("0r-apartment:Server:PlayerHasItem", function(hasItem)
        if not hasItem then
            return Client.Functions.SendNotify(_t("game.donot_have_enough_items", item), "error")
        end
        TriggerServerEvent("0r-apartment:Server:UnauthorizedEntry", apartmentId, roomId)
        local apartmentId = apartmentId
        local roomId = roomId
        Utils.Functions.LockPickGame(function(state)
            if state == nil then
                return Client.Functions.SendNotify(_t("game.error", "Lock pick..."), "error")
            end
            TriggerServerEvent("0r-apartment:Server:PlayerRemoveItem", item, 1)
            if state then
                Client.Functions.GetIntoApartmentRoom(apartmentId, roomId)
            end
        end)
    end, item)
end

function Client.Functions.CreateRoomModifyTargets()
    local hash = GetHashKey('hei_prop_hei_keypad_01')

    -- gỡ model cũ (nếu có)
    exports.ox_target:removeModel(hash)
    exports.ox_target:RemoveIndicatorDot("tablet_keypad")

    -- add model target
    exports.ox_target:addModel(hash, {
        {
            name     = "open_tablet",
            icon     = "fa-solid fa-tablet",
            label    = "Công tắc",
            distance = 5.0,
            onSelect = function()
                Client.Functions.OpenTabletInRoom()
            end
        }
    })

    -- tìm entity keypad gần người chơi và gắn DOT bằng (id, coords, opts)
    local ped   = PlayerPedId()
    local base  = GetEntityCoords(ped)
    local obj   = GetClosestObjectOfType(base, 5.0, hash, false)
    if obj and obj ~= 0 then
        local pos = GetEntityCoords(obj)
        exports.ox_target:AddIndicatorDot("tablet_keypad", pos, {
            distance = 2.0,  -- khoảng cách hiện label dot
            zOffset  = 0.15  -- nâng dot ngang ngực một chút
        })
    end
end




function Client.Functions.ExitRoom()
    Client.Functions.CloseTablet()
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    if Client.Player.inApartment and Client.Player.inRoom then
        Client.Functions.TriggerServerCallback("0r-apartment:Server:ExitRoom", function(response)
            if not response.error then
                Client.Functions.SendNotify(_t("game.room_been_returned"), "success")
            else
                Client.Functions.SendNotify(_t("game.error", response.error), "error")
            end
            Wait(1000)
            DoScreenFadeIn(500)
        end, Client.Player.inApartment, Client.Player.inRoom.room_id)
    end
end

function Client.Functions.ExitRoomRemote(apartmentId, roomId)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:ExitRoom", function(response)
        if not response.error then
            Client.Functions.SendNotify(_t("game.room_been_returned"), "success")
        else
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, apartmentId, roomId)
end

function Client.Functions.GivePermUser(target)
    if not Client.Player.inRoom then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GivePermUser", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, tonumber(target), Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.DeletePermUser(targetIdentity)
    if not Client.Player.inRoom then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:DeletePermUser", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, targetIdentity, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.AuthorizeUser(targetIdentity)
    if not Client.Player.inRoom then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:AuthorizeUser", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, targetIdentity, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.OpenWardrobe()
    if not Client.Player.inRoom then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:PlayerIsGuestInRoom", function(result)
        if result then
            if Utils.Functions.HasResource("qb-clothing") then
                TriggerEvent("qb-clothing:client:openOutfitMenu")
            elseif Utils.Functions.HasResource("esx_skin") then
                TriggerEvent("esx_skin:openSaveableRestrictedMenu", nil, nil,
                    {
                        "tshirt_1", "tshirt_2",
                        "torso_1", "torso_2",
                        "decals_1", "decals_2",
                        "arms", "arms_2",
                        "pants_1", "pants_2",
                        "shoes_1", "shoes_2",
                        "bags_1", "bags_2",
                        "chain_1", "chain_2",
                        "helmet_1", "helmet_2",
                        "glasses_1", "glasses_2",
                        "watches_1", "watches_2"
                    }
                )
            elseif Config.ClothMenuEventName then
                exports.advanced_outfit:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current')
            end
        end
    end, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.OpenStash()
    if not Client.Player.inRoom then return end
    local stashId = "apartment_stash:" ..
        Client.Player.inApartment ..
        ":"
        .. Client.Player.inRoom.room_id
    local maxSlot = Config.InteriorHotelRoom.stash.slots
    local maxWeight = Config.InteriorHotelRoom.stash.maxWeight
    if Config.InventoryType == "ox_inventory" then
        if Utils.Functions.HasResource("ox_inventory") then
            exports.ox_inventory:openInventory("stash", stashId)
        end
    elseif Config.InventoryType == "qb_inventory" then
        if Utils.Functions.HasResource("qb-inventory") then
            TriggerServerEvent("0r-apartment:Server:OpenStash", stashId, {
                maxweight = maxWeight,
                slots = maxSlot
            })
            TriggerEvent("inventory:client:SetCurrentStash", stashId)
        end
    elseif Config.InventoryType == "qs_inventory" then
        if Utils.Functions.HasResource("qs-inventory") then
            TriggerServerEvent("0r-apartment:Server:OpenStash", stashId, {
                maxweight = maxWeight,
                slots = maxSlot
            })
            TriggerEvent("inventory:client:SetCurrentStash", stashId)
        end
    else
        Utils.Functions.CustomInventory.OpenInventory("stash", stashId, {
            maxWeight = maxWeight,
            slots = maxSlot
        })
    end
end

function Client.Functions.SetRoomLights(state, wait)
    SetTimeout(wait or 100, function()
        SetArtificialLightsState(state)
    end)
end

function Client.Functions.UpdateRoomLights(state)
    if not Client.Player.inRoom then return end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:UpdateRoomLights", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        end
    end, state, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.SpawnRoomFurnitures()
    local function placeOnGround(model)
        for _, category in pairs(Config.Furniture.Items) do
            for _, item in pairs(category.items or {}) do
                if item.model == model then
                    return category.placeOnGround
                end
            end
        end
        return false
    end
    local furnitures = Client.Player.inRoom.furnitures
    for _, furniture in pairs(furnitures or {}) do
        if furniture.isPlaced then
            local model = furniture.model
            local pos = furniture.pos
            local up = vec3(furniture.up.x, furniture.up.y, furniture.up.z)
            local rot = furniture.rot
            local index = furniture.index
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
                SetEntityInvincible(createdObject, true)
                if placeOnGround(model) then
                    PlaceObjectOnGroundProperly(createdObject)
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
        end
    end
end

function Client.Functions.BuyNewFurniture(furniture)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:BuyFurniture", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        else
            Client.Functions.SendNotify(_t("game.new_furniture_purchased"), "success")
        end
    end, furniture, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.PreviewFurniture(furniture)
    Client.Functions.ClearPreviewObject()
    Wait(100)
    local modelHash = furniture.model
    if not Utils.Functions.RequestModel(modelHash) then return false end
    local rotation = GetCamRot(Client.Player.decorationCam, 2)
    local xVect = 2.5 * math.sin(Utils.Functions.degToRad(rotation.z)) * -1.0
    local yVect = 2.5 * math.cos(Utils.Functions.degToRad(rotation.z))
    local playerPos = Client.Player.position
    local previewObject = CreateObject(modelHash,
        playerPos.x + xVect, playerPos.y + yVect, playerPos.z,
        false, false, false)
    if previewObject ~= 0 then
        SetEntityAsMissionEntity(previewObject, true, true)
        SetEntityCollision(previewObject, false, true)
        PlaceObjectOnGroundProperly(previewObject)
        SetEntityCompletelyDisableCollision(previewObject, true)
        FreezeEntityPosition(previewObject, true)
        SetEntityAlpha(previewObject, 155, false)
        Client.Player.previewObject = previewObject
        local _, _, scale = GetEntityMatrix(previewObject)
        Client.Player._pObjScale = scale
        SetModelAsNoLongerNeeded(modelHash)
        return Client.Player.previewObject
    end
    return false
end

function Client.Functions.OwnedFurniturePlaceGround(furniture, category)
    local objId = Client.Functions.PreviewFurniture(furniture)
    if objId then
        Client.Player.lastEditedFurniture = {
            category = category,
            objectId = objId,
            model = furniture.model,
        }
    end
end

function Client.Functions.OwnedFurniturePutInStorage(furniture)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:FurniturePutInStorage", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        else
            Client.Functions.SendNotify(_t("game.furniture_removed_storage"), "success")
        end
    end, furniture, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.OwnedFurnitureEdit(furniture, category)
    local furniture = Utils.Functions.deepCopy(furniture)
    Client.Functions.OwnedFurniturePutInStorage(furniture)
    Wait(1)
    local objId = Client.Functions.PreviewFurniture(furniture)
    if objId then
        local pos = furniture.pos
        local rot = furniture.rot
        local up = vec3(furniture.up.x, furniture.up.y, furniture.up.z)
        local forward, right, _, at = GetEntityMatrix(objId)
        SetEntityMatrix(objId, forward, right, up, at)
        SetEntityCoords(objId, pos.x, pos.y, pos.z)
        SetEntityRotation(objId, rot.x, rot.y, rot.z)
        Client.Player.lastEditedFurniture = {
            category = category,
            objectId = objId,
            model = furniture.model,
        }
    end
end

function Client.Functions.ClearPreviewObject()
    local previewObject = Client.Player.previewObject
    if previewObject and DoesEntityExist(previewObject) then
        DeleteEntity(previewObject)
    end
    Client.Player.previewObject = nil
    Client.Player.lastEditedFurniture = nil
end

function Client.Functions.ReSellFurniture(furniture)
    Client.Functions.TriggerServerCallback("0r-apartment:Server:ReSellFurniture", function(response)
        if response.error then
            Client.Functions.SendNotify(_t("game.error", response.error), "error")
        else
            Client.Functions.ClearPreviewObject()
            Client.Functions.SendNotify(_t("game.furniture_refund"), "success")
        end
    end, furniture, Client.Player.inApartment, Client.Player.inRoom.room_id)
end

function Client.Functions.CreateDecorationCamera()
    local PlayerPedId = PlayerPedId()
    local rot = GetEntityRotation(PlayerPedId)
    local pos = GetEntityCoords(PlayerPedId, true)
    Client.Player.decorationCam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA",
        pos.x, pos.y, pos.z,
        rot.x, rot.y, rot.z,
        60.00, false, 0
    )
    SetCamActive(Client.Player.decorationCam, true)
    RenderScriptCams(true, false, 1, true, true)
end

function Client.Functions.SetDefaultCamera()
    RenderScriptCams(false, true, 500, true, true)
    SetCamActive(Client.Player.decorationCam, false)
    DestroyCam(Client.Player.decorationCam, true)
    DestroyAllCams(true)
end

function Client.Functions.OpenedDecorationMode()
    Client.Player.inDecorationMode = true
    local PlayerPedId = PlayerPedId()
    Client.Player.position = GetEntityCoords(PlayerPedId, true)
    SetEntityVisible(PlayerPedId, false)
    FreezeEntityPosition(PlayerPedId, true)
    Client.Functions.CreateDecorationCamera()
    Utils.Functions.HideHud()
    Client.Functions.__Thread_Furniture()
end

function Client.Functions.ClosedDecorationMode()
    Client.Player.inDecorationMode = false
    Client.Functions.ClearPreviewObject()
    local PlayerPedId = PlayerPedId()
    SetEntityVisible(PlayerPedId, true)
    Client.Functions.SetDefaultCamera()
    EnableAllControlActions(0)
    Utils.Functions.VisibleHud()
    Wait(100)
    FreezeEntityPosition(PlayerPedId, false)
end

function Client.Functions.OpenCameraMode()
    local PlayerPedId = PlayerPedId()
    Client.Player.position = GetEntityCoords(PlayerPedId)
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    Client.Functions.TriggerServerCallback("0r-apartment:Server:ToggleCameras", function(state)
        if state then
            Client.Player.inCameraMode = true
            FreezeEntityPosition(PlayerPedId, true)
            SetEntityCollision(PlayerPedId, false, false)
            SetEntityVisible(PlayerPedId, false)
            Utils.Functions.HideHud()
            Client.Functions.__Thread_Cameras()
        end
    end, true, Client.Player.inApartment, Client.Player.inRoom.room_id, Config.InteriorHotelCorridor.coords.cameras[1])
end

function Client.Functions.CloseCameraMode(noq)
    if noq then
        Client.Player.inCameraMode = false
        local PlayerPedId = PlayerPedId()
        ClearFocus()
        ClearTimecycleModifier()
        ClearExtraTimecycleModifier()
        RenderScriptCams(false, false, 0, true, false)
        SetFocusEntity(PlayerPedId)
        FreezeEntityPosition(PlayerPedId, false)
        SetEntityCollision(PlayerPedId, true, true)
        SetEntityVisible(PlayerPedId, true)
        SetEntityCoords(PlayerPedId, Client.Player.position)
        EnableAllControlActions(0)
        Utils.Functions.VisibleHud()
        return
    end
    local PlayerPedId = PlayerPedId()
    Client.Functions.TriggerServerCallback("0r-apartment:Server:ToggleCameras", function(state)
        if state then
            Client.Player.inCameraMode = false
            ClearFocus()
            ClearTimecycleModifier()
            ClearExtraTimecycleModifier()
            RenderScriptCams(false, false, 0, true, false)
            SetFocusEntity(PlayerPedId)
            FreezeEntityPosition(PlayerPedId, false)
            SetEntityCollision(PlayerPedId, true, true)
            SetEntityVisible(PlayerPedId, true)
            EnableAllControlActions(0)
            Utils.Functions.VisibleHud()
        end
    end, false, Client.Player.inApartment, Client.Player.inRoom.room_id, Client.Player.position)
end

function Client.Functions.PlaceLastSelectedFurniture()
    local furniture = Client.Player.lastEditedFurniture
    if furniture then
        local objectId = furniture.objectId
        local _, _, up, _ = GetEntityMatrix(objectId)
        furniture.pos = GetEntityCoords(objectId)
        furniture.rot = GetEntityRotation(objectId)
        furniture.up = up
        Client.Functions.ClearPreviewObject()
        TriggerServerEvent("0r-apartment:Server:PlaceFurniture",
            Client.Player.inApartment, Client.Player.inRoom.room_id,
            furniture
        )
    end
end

function CheckCamRotationInput(cam)
    local rightAxisX = GetDisabledControlNormal(0, 220)
    local rightAxisY = GetDisabledControlNormal(0, 221)
    local oldRotation = GetCamRot(cam, 2)
    local rotation = GetCamRot(cam, 2)

    if rightAxisX ~= 0.0 or rightAxisY ~= 0.0 then
        local new_z = rotation.z + rightAxisX * -1.0 * (2.0) * (4.0 + 0.1)
        local minRotation = -20.5
        local maxRotation = 20.0
        local sensitivity = 2.0
        local axisMultiplier = -1.0
        local additionalMultiplier = 4.0
        local clampMargin = 0.1
        local new_x = math.max(
            math.min(
                maxRotation,
                rotation.x + rightAxisY * axisMultiplier * sensitivity * (additionalMultiplier + clampMargin)
            ),
            minRotation
        )
        if oldRotation.z ~= new_z or oldRotation.x ~= new_x then
            SetCamRot(cam, new_x, 0.0, new_z, 2)
        end
    end
end

function CheckCamMovementInput(cam)
    if not IsControlPressed(0, 32) and
        not IsControlPressed(0, 33) then
        return
    end
    local speed = 0.05
    if IsDisabledControlPressed(0, 21) then     -- Sol Shift
        speed = 0.1
    elseif IsDisabledControlPressed(0, 36) then -- Sol Ctrl
        speed = 0.01
    end

    local rotation = GetCamRot(cam, 2)
    local maxDistance = 10.0

    local degToRadZ = Utils.Functions.degToRad(rotation.z)
    local sinZ = math.sin(degToRadZ)
    local cosZ = math.cos(degToRadZ)
    local tanXMinusY = math.tan(Utils.Functions.degToRad(rotation.x) - Utils.Functions.degToRad(rotation.y))

    local xVect = speed * sinZ * -1.0
    local yVect = speed * cosZ
    local zVect = speed * tanXMinusY

    local playerPos = {
        x = Client.Player.position.x,
        y = Client.Player.position.y,
        z = Client.Player.position.z,
    }

    if IsControlPressed(0, 32) then -- W
        playerPos.x = playerPos.x + xVect
        playerPos.y = playerPos.y + yVect
        playerPos.z = playerPos.z + zVect
    elseif IsControlPressed(0, 33) then -- S
        playerPos.x = playerPos.x - xVect
        playerPos.y = playerPos.y - yVect
        playerPos.z = playerPos.z - zVect
    end

    local camPos = vec3(playerPos.x, playerPos.y, playerPos.z)
    local currentCamPos = GetCamCoord(cam)
    if camPos ~= currentCamPos then
        local intEnterCoords = vec3(Config.InteriorHotelRoom.coords.enter)
        local distance = #(intEnterCoords - currentCamPos)
        if distance < maxDistance then
            SetCamCoord(cam, camPos)
            Client.Player.position = camPos
        else
            local _coord = vec3(intEnterCoords.x, intEnterCoords.y, intEnterCoords.z + 1.5)
            SetCamCoord(cam, _coord)
            Client.Player.position = _coord
        end
    end
end

function CheckObjectMovementInput(object)
    local xVect = Config.Furniture.MovementSpeed
    local yVect = Config.Furniture.MovementSpeed
    local zVect = Config.Furniture.MovementSpeed
    local oldObjPos = GetEntityCoords(object)
    local objPos = GetEntityCoords(object)
    local polygon = Config.InteriorHotelRoom.coords.poly
    if IsControlPressed(0, 27) or IsDisabledControlPressed(0, 27) then -- Up Arrow
        objPos = GetOffsetFromEntityInWorldCoords(object, 0, -yVect, 0)
    end

    if IsControlPressed(0, 173) or IsDisabledControlPressed(0, 173) then -- Down Arrow
        objPos = GetOffsetFromEntityInWorldCoords(object, 0, yVect, 0)
    end

    if IsControlPressed(0, 174) or IsDisabledControlPressed(0, 174) then -- Left Arrow
        objPos = GetOffsetFromEntityInWorldCoords(object, xVect, 0, 0)
    end

    if IsControlPressed(0, 175) or IsDisabledControlPressed(0, 175) then -- Right Arrow
        objPos = GetOffsetFromEntityInWorldCoords(object, -xVect, 0, 0)
    end

    if IsControlPressed(0, 44) or IsDisabledControlPressed(0, 44) then -- Page Up
        objPos = GetOffsetFromEntityInWorldCoords(object, 0, 0, zVect)
    end

    if IsControlPressed(0, 38) or IsDisabledControlPressed(0, 38) then -- Page Down
        objPos = GetOffsetFromEntityInWorldCoords(object, 0, 0, -zVect)
    end

    if IsControlJustPressed(0, 19) or IsDisabledControlJustPressed(0, 19) then -- Left Alt
        PlaceObjectOnGroundProperly(object)
        objPos = GetEntityCoords(object)
    end

    if oldObjPos ~= objPos then
        if Utils.Functions.PointInPolygon(objPos, polygon) then
            SetEntityCoords(object, objPos.x, objPos.y, objPos.z)
        end
    end
end

function CheckObjectRotationInput(object)
    local xVect = Config.Furniture.RotationSpeed
    local yVect = Config.Furniture.RotationSpeed
    local zVect = Config.Furniture.RotationSpeed
    local vecObjRot = GetEntityRotation(object)
    local oldObjRot = GetEntityCoords(object)
    local objRot = { x = vecObjRot.x, y = vecObjRot.y, z = vecObjRot.z }

    if IsControlPressed(0, 27) or IsDisabledControlPressed(0, 27) then -- Up Arrow
        objRot.x = objRot.x + xVect
    end

    if IsControlPressed(0, 173) or IsDisabledControlPressed(0, 173) then -- Down Arrow
        objRot.x = objRot.x - xVect
    end

    if IsControlPressed(0, 174) or IsDisabledControlPressed(0, 174) then -- Left Arrow
        objRot.z = objRot.z + zVect
    end

    if IsControlPressed(0, 175) or IsDisabledControlPressed(0, 175) then -- Right Arrow
        objRot.z = objRot.z - zVect
    end

    if IsControlPressed(0, 10) or IsDisabledControlPressed(0, 10) then -- Page Up
        objRot.y = objRot.y + yVect
    end

    if IsControlPressed(0, 11) or IsDisabledControlPressed(0, 11) then -- Page Down
        objRot.y = objRot.y - yVect
    end

    if IsControlJustPressed(0, 19) or IsDisabledControlJustPressed(0, 19) then -- Left Alt
        objRot = { x = 0.0, y = 0.0, z = 0.0 }
    end
    if oldObjRot ~= vec(objRot.x, objRot.y, objRot.z) then
        SetEntityRotation(object, objRot.x, objRot.y, objRot.z)
    end
end

function Client.Functions.CreateCorridorDoorTargets()
    Client.Functions.DeleteCorridorDoorTargets()
    local zoneName = "0r-apartment:DoorTarget:MainDoor"
    local coords = Config.InteriorHotelCorridor.coords.mainDoor + vec4(0.15, 0.15, 0.0, 0.0)
    Client.Functions.AddZoneTarget("corridor_door", "box", zoneName, coords, {
        icon = "fa-solid fa-door-open",
        label = _t("game.leave_apartment"),
    }, function()
        Client.Functions.LeaveApartmentCorridor(Client.Player.inApartment)
    end)
    --
    local xPlayerIdentity = Client.Functions.GetPlayerIdentifier()
    for key, room in pairs(Config.Rooms) do
        local roomId = room.room_id
        local func = function(_roomId)
            local function checkRoomStatus(rId)
                for _, value in pairs(Client.Player.rooms) do
                    if value.room_id == rId and value.apartment_id == Client.Player.inApartment then
                        return true
                    end
                end
                for _, value in pairs(Client.SoldRooms) do
                    if value.room_id == rId and value.apartment_id == Client.Player.inApartment then
                        if value.owner == xPlayerIdentity then
                            return true
                        end
                        for _, permission in pairs(value.permissions) do
                            if permission.user == xPlayerIdentity then
                                return true
                            end
                        end
                    end
                end
                return false
            end
            if checkRoomStatus(_roomId) then
                Client.Functions.GetIntoApartmentRoom(Client.Player.inApartment, _roomId)
            else
                Client.Functions.UnauthorizedEntry(Client.Player.inApartment, _roomId)
            end
        end
        local zoneName = "0r-apartment:DoorTarget:" .. key
        local coords = room.coords.door
        Client.Functions.AddZoneTarget("corridor_door", "box", zoneName, coords, {
            icon = "fa-solid fa-door-open",
            label = _t("game.get_in_the_room", roomId),
        }, function()
            func(roomId)
        end)
    end
end

function Client.Functions.CreateElevator(floor)
    Client.Functions.DeleteElevator()
    local coords = Config.Elevator.coords.stops[floor or 0]
    local model = "qua_nmotel_corridor_asansor"
    Utils.Functions.RequestModel(model)
    local object = CreateObjectNoOffset(model, coords.x, coords.y, -170.47, true, true)
    SetEntityCoords(object, coords.x, coords.y, coords.z)
    SetEntityRotation(object, 0.0, 0.0, -19.78)
    SetEntityAsMissionEntity(object, true, true)
    SetEntityCollision(object, false, true)
    SetEntityCompletelyDisableCollision(object, true)
    FreezeEntityPosition(object, true)
    while not NetworkGetEntityIsNetworked(object) do
        NetworkRegisterEntityAsNetworked(object)
        Wait(1)
    end
    local netId = ObjToNet(object)
    SetNetworkIdCanMigrate(netId, true)
    NetworkUseHighPrecisionBlending(netId, true)
    SetModelAsNoLongerNeeded(model)
    return netId
end

function Client.Functions.CheckElevator()
    Client.Functions.__Thread_Elevator()
    if Config.NoElevator then return end
    local function _createElevator(apartmentId)
        local netId = Client.Functions.CreateElevator(Client.ApartmentElevator.floor or 0)
        Client.ApartmentElevator.netId = netId
        TriggerServerEvent("0r-apartment:Server:OnCreatedElevator", apartmentId, netId)
    end
    local apartmentId = Client.Player.inApartment
    Client.Functions.TriggerServerCallback("0r-apartment:Server:GetElevatorState", function(state)
        if state.noap then return end
        if not state.created and not state.creating then
            _createElevator(apartmentId)
        else
            Client.ApartmentElevator.netId = state.netId
            Client.ApartmentElevator.onMove = state.onMove
            Client.ApartmentElevator.floor = state.floor
            local count = 0
            local created = false
            while not NetworkDoesEntityExistWithNetworkId(state.netId) do
                if count > 100 then
                    created = true
                    _createElevator(apartmentId)
                    break
                end
                count = count + 1
                Wait(16)
            end
            if not created then
                count = 0
                while NetworkDoesEntityExistWithNetworkId(state.netId) and not DoesEntityExist(NetToEnt(state.netId)) do
                    if count > 100 then
                        created = true
                        _createElevator(apartmentId)
                        break
                    end
                    count = count + 1
                    Wait(16)
                end
            end
            Client.Functions.DeleteElevatorTargets()
            Client.Functions.CreateElevatorCallTargets()
            Client.Functions.CreateElevatorInTargets()
        end
    end, apartmentId)
end

function Client.Functions.DeleteElevatorTargets()
    local models = { "v_ilev_garageliftdoor", -1239650571 }
    Client.Functions.RemoveTarget(models, "model")
end

function Client.Functions.CallElevator()
    local function _getPlayerFloor(playerCoords)
        for key, value in pairs(Config.Elevator.coords.stops) do
            if #(vec2(playerCoords) - vec2(value)) < 2.5 and (math.abs(playerCoords.z - value.z) < 2.5) then
                return key
            end
        end
        return nil
    end
    local targetFloor = _getPlayerFloor(GetEntityCoords(PlayerPedId()))
    if targetFloor then
        Client.Functions.TriggerServerCallback("0r-apartment:Server:MoveElevator", function(state)
            if state.onMove then
                Client.Functions.SendNotify(_t("game.elevator_already_move"), "info")
            else
                Client.Functions.SendNotify(_t("game.elevator_on_move"), "success", 2500)
            end
        end, Client.Player.inApartment, targetFloor)
    end
end

function Client.Functions.CreateElevatorCallTargets()
    local models = "v_ilev_garageliftdoor"
    Client.Functions.AddTargetModel("elevator", "model", models, {
        icon = "fa-solid fa-elevator",
        label = _t("game.call_elevator"),
    }, function()
        Client.Functions.CallElevator()
    end)
end

function Client.Functions.CreateElevatorInTargets()
    local models = -1239650571
    local func   = function()
        local function playerInElevator(playerCoords)
            for key, value in pairs(Config.Elevator.coords.stops) do
                if #(vec2(playerCoords) - vec2(value)) < 1.0 and (math.abs(playerCoords.z - value.z) < 1.0) then
                    return key
                end
            end
            return nil
        end
        local playerInElevator = playerInElevator(GetEntityCoords(PlayerPedId()))
        if Client.Player.inApartment and playerInElevator then
            Client.Functions.SendReactMessage("ui:setRouter", "elevator")
            Client.Functions.SendReactMessage("ui:setVisible", true)
            SetNuiFocus(true, true)
        end
    end
    Client.Functions.AddTargetModel("elevator", "model", models, {
        icon = "fa-solid fa-elevator",
        label = _t("game.select_floor"),
    }, func)
end

function Client.Functions.LeaveApartmentCorridor(apartmentId)
    Client.Functions.DeleteElevatorTargets()
    Client.Functions.DeleteCorridorDoorTargets()
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(100) end
    TriggerServerEvent("0r-apartment:Server:LeaveApartment", apartmentId)
    Wait(1000)
    DoScreenFadeIn(500)
end

function Client.Functions.OnPlayerLogout()
    TriggerServerEvent("0r-apartment:Server:OnPlayerLogout")
end

function IsPlayerMetaInsideRoom()
    if Client.Player.inApartment or Client.Player.inRoom then
        return nil, nil
    end
    local apartmentId, roomId = Client.Functions.GetPlayerApartMeta()
    return apartmentId, roomId
end

function Client.Functions.CheckLastRoom()
    local apartmentId, roomId = IsPlayerMetaInsideRoom()
    if apartmentId and apartmentId ~= -1 then
        local playerCoords = GetEntityCoords(cache.ped)
        local roomCoords = vec3(-361.94000000, -835.73000000, -164.81000000)
        local apartmentCoords = vec3(-419.10950000, -814.12890000, -164.65000000)
        Client.Player.inApartment = apartmentId
        local interiorApartDist = #(playerCoords - apartmentCoords)
        if roomId then
            local interiorRoomDist = #(playerCoords - roomCoords)
            if interiorRoomDist < 15.0 then
                Client.Functions.GetIntoApartmentRoom(apartmentId, roomId, true)
                return
            end
        end
        if interiorApartDist < 35.0 then
            local coords = Config.Apartments[apartmentId].coords.enter
            DoScreenFadeOut(500)
            while not IsScreenFadedOut() do Wait(100) end
            TriggerServerEvent("0r-apartment:Server:SetPlayerRoutingBucket", apartmentId, coords)
            Wait(500)
            DoScreenFadeIn(500)
        end
    end
end

function Client.Functions.SetupExtraApps()
    if Config.HasTowTruck and Utils.Functions.HasResource("0r-towtruck") then
        Client.Functions.SendReactMessage("ui:InstallExtraApp", "towtruck")
    end
    if Config.HasDelivery and Utils.Functions.HasResource("0r-delivery") then
        Client.Functions.SendReactMessage("ui:InstallExtraApp", "delivery")
    end
end

function Client.Functions.RoomLightClockSync()
    if Client.Player.inApartment and Client.Player?.inRoom?.options?.lights then return end
    CreateThread(function()
        while Client.Player.inApartment and Client.Player.inRoom do
            if Client.Player.inRoom.options.lights then
                break
            end
            NetworkOverrideClockTime(1, 0, 0)
            Wait(1)
        end
    end)
end

function Client.Functions.RoomFrameworkSync(entry)
    if Utils.Functions.HasResource("cd_easytime") then
        TriggerEvent("cd_easytime:PauseSync", entry)
    elseif Utils.Functions.HasResource("qb-weathersync") then
        if entry then
            TriggerEvent("qb-weathersync:client:DisableSync")
        else
            TriggerEvent("qb-weathersync:client:EnableSync")
        end
    elseif Utils.Functions.HasResource("vSync") then
        TriggerEvent("vSync:toggle", entry)
    end
    if entry then
        Wait(500)
        NetworkOverrideClockTime(1, 0, 0)
    end
end

-- @ --
function Client.Functions.StartCore()
    Wait(1000)
    Client.Functions.LoadPlayerData()
    Client.Functions.SetupApartmentsArea()
    Client.Functions.SetupExtraApps()
    Client.Functions.CheckLastRoom()
end

function Client.Functions.StopCore()
    Client.Functions.DeleteTargets()
    Client.Functions.DeleteBlips()
    Client.Functions.DeleteObjects()
    if Client.Player.inDecorationMode then
        Client.Functions.ClosedDecorationMode()
    end
    if Client.Player.inCameraMode then
        Client.Functions.CloseCameraMode(true)
    end
    -- @ --
    Client.Player = {
        characterName = nil,
        rooms = {},
        inApartment = nil,
        inRoom = nil,
        inDecorationMode = false,
        decorationCam = nil,
        lastEditedFurniture = nil,
        previewObject = nil,
        position = vec3(0, 0, 0),
        _pObjScale = vec3(0, 0, 0),
        createdFurnitures = {},
        inCameraMode = false,
    }
end
