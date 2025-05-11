SelectBlackMarket = function(entity)
    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(entity), GetEntityCoords(PlayerPedId()))

    TaskLookAtEntity(entity, PlayerPedId(), 5500.0, 2048, 3)
    TaskTurnPedToFaceEntity(entity, PlayerPedId(), 5500)
    TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    SetPedKeepTask(entity, false)
    SetEntityAsNoLongerNeeded(entity)

    local NumRand = math.random(100)
    if NumRand < Config.Rate[ZoneIsHood()].BlackMarket.Chance then
        local RoadName = lib.callback.await('vBlackMarket:callback:GetBlackMarket', source)

        NumRand = math.random(100)
        if NumRand < 50 then
            local coords = exports.vBlackMarket.GetCoords()
            if coords then
                RoadName = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.x, coords.y, coords.z))
            end
        end

        exports['envi-interact']:PedInteraction(entity, {
            title = 'Citizen Talking...',
            speech = Config.Speech['black_market'][math.random(#Config.Speech['black_market'])]:format(RoadName or 'Davis Avenue'),
            menuID = 'drugsell_blackmarket',
            position = 'center',
            greeting = 'GENERIC_HI',
            focusCam = false,
            options = {
                {
                    key = 'E',
                    label = 'Done',
                    reaction = 'GENERIC_SHOCKED_HIGH',
                    selected = function(data)
                        exports['envi-interact']:CloseMenu(data.menuID)
                        StopDeal(entity, false, false)
                    end,
                },
            }
        })
    else
        StopDeal(entity, false, true)
    end
end