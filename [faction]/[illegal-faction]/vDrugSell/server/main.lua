local BlackMarketStreet = nil


Citizen.CreateThread(function()
    while true do
        
        BlackMarketStreet = Config.RoadName[math.random(#Config.RoadName)]
        print(BlackMarketStreet)
        Wait(60000 * 30)
    end
end)


lib.callback.register('vBlackMarket:callback:GetBlackMarket', function(source)
    if not BlackMarketStreet then
        BlackMarketStreet = math.random(#Config.RoadName)
    end
    return BlackMarketStreet
end)