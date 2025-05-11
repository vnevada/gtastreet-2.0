function EntityFaceEntity(entity, coords, toCoords)
    local headingX      = toCoords.x - coords.x
    local headingY      = toCoords.y - coords.y
    local heading       = GetHeadingFromVector_2d(headingX, headingY)

    SetEntityHeading(entity, heading)
end

function StopDeal(entity, interacted, damaged)
    ClearPedTasksImmediately(PlayerPedId())
    if DoesEntityExist(entity) then
        ClearPedTasksImmediately(entity)
        if damaged then

            local NumRand = math.random(100)
            if NumRand <= Config.Rate[ZoneIsHood()].Interact['Police'].Chance then
                local coords = GetEntityCoords(PlayerPedId())
                local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
                local streetname = GetStreetNameFromHashKey(substreet)
                local id = GetPlayerServerId(PlayerId())
                local text = ('Có người đang giao dịch chất cấm tại %s.'):format(streetname)
                local panic = true
                TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'Illegal Trading', text, coords, panic, id)
            end

            local AGGRESSIVE_GROUP = "AGGRESSIVE"
            AddRelationshipGroup(AGGRESSIVE_GROUP)
    
            SetPedCombatAttributes(entity, 46, 1)
            SetPedFleeAttributes(entity, 0, 0)
            SetPedCombatRange(entity, 2)
            SetPedRelationshipGroupHash(entity, GetHashKey(AGGRESSIVE_GROUP))
            SetRelationshipBetweenGroups(5, GetHashKey("PLAYER"), GetHashKey(AGGRESSIVE_GROUP))
            SetRelationshipBetweenGroups(5, GetHashKey(AGGRESSIVE_GROUP), GetHashKey("PLAYER"))
            TaskCombatPed(entity, PlayerPedId(), 0, 16)
            SetPedKeepTask(PlayerPedId(), true)

            SetEntityMaxHealth(entity, 200)
            SetEntityHealth(entity, 180)

            ProxMessage(GetEntityCoords(entity), 6, ('Citizen #%s nói: '):format(entity) .. Config.Speech['interact_fail'][math.random(1, #Config.Speech['interact_fail'])])

            local random, emote = math.random(2), '* ve mat tuc gian'
            if random == 1 then emote = '* ve mat kho chiu' end

            local time = 200
            while not (time == 0)  do
                Wait(1)
                time = time - 1
                local coords = GetEntityCoords(entity)
                AdvancedDraw3DText(194, 163, 218, coords+vector3(0.0,0.0,1.0), 0.25, emote)
            end
        else
            TaskTurnPedToFaceEntity(entity, PlayerPedId(), 5500)
            TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    
            SetPedKeepTask(entity, false)
            SetEntityAsNoLongerNeeded(entityped)
            ClearPedTasksImmediately(entity)
        end

        if interacted then
            Entity(entity).state:set('DrugSelled', true, true)
        end
        Entity(entity).state:set('DrugInteract', false, true)
    end
end

function GetZoneLimit(zone)
    if not zone then
        return print(('[V-DEBUG] Drug Sell - Zone %s không hợp lệ, vui lòng báo cho Development Team.'):format(zone))
    end
    local checkCount = lib.callback.await('DrugSell:server:GetSellCount', source, zone)

    local count = 0

    while not checkCount do
        checkCount = lib.callback.await('DrugSell:server:GetSellCount', source, zone)
        if count > 5 then
            print(('[V-DEBUG] Drug Sell - Không thể lấy được Limit Count của khu vực %s, vui lòng báo cho Development Team.'):format(zone))
        end
        count += 1
        Wait(500)
    end
    return checkCount
end

function SendClientMessage(playerId, message)
    exports.core_function:SendClientMessage(playerId, 255, 255, 255, message)
end

function ProxMessage(coords, maxDist, message)
    local player = lib.getNearbyPlayers(coords or GetEntityCoords(PlayerPedId()), maxDist, true)

    for _, p in pairs(player) do
        local serverId = GetPlayerServerId(p.id)
        SendClientMessage(serverId, message)
    end
end

function AdvancedDraw3DText(r, g, b, coords, scale, text)
    SetTextColour(r, g, b, 255)
    SetTextScale(scale, scale)
    SetTextFont(0)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z-0.07, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function CheckModel(entity)
    local results = true
    for i, v in pairs(Config.BlacklistModel) do
        if GetEntityModel(entity) == v then
            results = false
        end
    end
    return results
end