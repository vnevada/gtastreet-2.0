    local vfunc = exports.core_function

local NUI = {}

function int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

local ResellFish = 0

RegisterCommand('sellfish', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local serverHour = lib.callback.await('Fishing:callback:GetServerTime', source)

    if serverHour >= 2 and serverHour <= 4 then
        return exports.core_function:Notify(playerId,  5000, 'error', 'Bạn không thể bán cá vào khung giờ này', '')
    end 

    local results = lib.callback.await('vFishing:callback:GetPlayerFish', source)
    if not results then
        return exports.core_function:Notify(playerId,  5000, 'error', 'Bán cá thất bại', ('Bạn có cá bị úng/thối trong người, không thể bán cho doanh nghiệp.'):format(ResellFish))
    end

    if ResellFish > 0 then return exports.core_function:Notify(playerId,  5000, 'error', 'Bán cá thất bại', ('Bạn ~r~cần phải chờ %s giây nữa~w~ mới có thể bán cá.'):format(ResellFish))  end
    NUI:ShowMenu(playerId)
end)

function NUI:ShowMenu(playerId)
    local playerId = GetPlayerServerId(PlayerId())
    if ResellFish > 0 then return exports.core_function:Notify(playerId,  5000, 'error', 'Bán cá thất bại', ('Bạn ~r~cần phải chờ %s giây nữa~w~ mới có thể bán cá.'):format(ResellFish))  end
    ESX.TriggerServerCallback('FishSell:server:GetData', function(cb)
        if cb then
            local findFish = true
            for i=1, #cb, 1 do
                local playerPed = PlayerPedId()
                local coords = GetEntityCoords(playerPed)
                local SellFishCoords = vector3(cb[i].posX, cb[i].posY, cb[i].posZ)
                local distance = #(coords - SellFishCoords)
                local vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(GetVehiclePedIsIn(PlayerPedId(), false)))

                if tostring(vehicleName) == 'TUG' or tostring(vehicleName) == 'TROPIC' then
                    if PlayerPedId() == GetPedInVehicleSeat(GetVehiclePedIsIn(PlayerPedId(), false), -1) then
                        if distance < 30.0 then
                            NUI:ShowFishFromType('casual', cb[i].id, true)
                            findFish = false
                        return end
                    end
                else
                    if distance < 5.0 then
                        print(cb[i].id)
                        NUI:ShowFishFromType('casual', cb[i].id, false)
                        findFish = false
                    return end
                end
            end
            if findFish then
                return NUI:ShowFindCoords() 
            end
        end
    end, playerId)
end

function NUI:ShowFishFromType(type, id, inBoat)
    ESX.TriggerServerCallback('FishSell:server:GetDataFromId', function(cb)
        if cb then
            for i=1, #cb, 1 do
                SendNUIMessage({
                    display = true,
                    nav = true,
                    type = type,
                    id = id,
                    casual = cb[i].Casual,
                    mid = cb[i].Mid,
                    top = cb[i].Top,
                    unknown = false,
                    inBoat = inBoat,
                })

                SetNuiFocus(true, true)
                if cb[i].Casual == 1 or cb[i].Mid == 1 or cb[i].Top == 1 then
                    if type == 'casual' then decode = json.decode(cb[i].CasualFish) end
                    if type == 'mid'    then decode = json.decode(cb[i].MidFish) end
                    if type == 'top'    then decode = json.decode(cb[i].TopFish) end
                    local count = false
                    local countFish = 0
                    for d, v in ipairs(decode) do
                        if v.price > 0 then
                            if not inBoat then
                                print(v.tag, exports.ox_inventory:GetItemCount(v.tag), exports.ox_inventory:GetItemCount(v.tag) > 0)
                                if exports.ox_inventory:GetItemCount(v.tag) > 0 then
                                    count = true
                                    countFish = countFish + 1
                                    if countFish > 1 then
                                        check = false
                                    end

                                    local serverHour = lib.callback.await('Fishing:callback:GetServerTime', source)
                                    local SellingRate, SellingType = nil, nil

                                    if not SellingRate then 
                                        if not Config.SellingRate[serverHour].Default then
                                            if Config.SellingRate[serverHour].Increase ~= 0 then
                                                SellingType = 'Increase'
                                                SellingRate = Config.SellingRate[serverHour].Increase
                                            end
                                            if Config.SellingRate[serverHour].Decrease ~= 0 then
                                                SellingType = 'Decrease'
                                                SellingRate = Config.SellingRate[serverHour].Decrease
                                            end
                                        else
                                            SellingType = 'Default'
                                            SellingRate = 0
                                        end
                                    end

                                    if SellingType ~= 'Default' then
                                        if SellingType == 'Increase' then   
                                            local TotalSellingRate = format_int((1 + SellingRate / 100))
                                            v.price = math.floor(v.price*TotalSellingRate)
                                        end
                                        if SellingType == 'Decrease' then   
                                            local TotalSellingRate = format_int((1 - SellingRate / 100))
                                            v.price = math.floor(v.price*TotalSellingRate)
                                       end
                                    end
                                    SendNUIMessage({
                                        display = true,
                                        nav = false,
                                        type = type,
                                        id = id,
                                        name = v.fishName,
                                        tag  = v.tag,
                                        price = v.price,
                                        current = exports.ox_inventory:GetItemCount(v.tag),
                                        unknown = false,
                                        sellAll = false,
                                        inBoat = inBoat,
                                    })
                                end
                            end
                            if inBoat then
                                local data = {}
                                local boatId = GetVehiclePedIsIn(PlayerPedId(), false)
                                local vehicleProp = ESX.Game.GetVehicleProperties(boatId)
                                ESX.TriggerServerCallback('FishSell:server:GetBoatItems', function(cb) data = cb end, vehicleProp.plate)
                                while json.encode(data) == '[]' do Wait(0) end

                                for _, inv in pairs(data.items) do
                                    if inv.name == v.tag and inv.count > 0 then
                                        count = true
                                        countFish = 3
                                        SendNUIMessage({
                                            display = true,
                                            nav = false,
                                            type = type,
                                            id = id,
                                            name = v.fishName,
                                            tag  = v.tag,
                                            price = v.price,
                                            current = inv.count,
                                            unknown = false,
                                            inBoat = inBoat,
                                            sellAll = true
                                        })
                                    end
                                end
                            end
                        end
                    end
                    
                    local sellAllFish = false
                    if countFish > 1 then sellAllFish = true end

                    if countFish > 1 then
                        SendNUIMessage({
                            display = true,
                            nav = false,
                            id = id,
                            type = type,
                            sellAll = sellAllFish,
                            inBoat = inBoat,
                        })
                    end

                    if not count then
                        SendNUIMessage({
                            display = true,
                            nav = false,
                            type = type,
                            unknown = true,
                            sellAll = sellAllFish,
                            inBoat = inBoat,
                        })
                    end
                end
            end
        end
    end, id)
end

RegisterNUICallback('fishing-selected-type', function(data, cb)
    NUI:ShowFishFromType(data.type, tonumber(data.id), data.inBoat)
    cb('ok')
end)

-- Citizen.CreateThread(function()
--     -- Wait(2000)
--     local amount, price, fishName = 2, 500, 'Salmon'
--     local serverHour = 4
--     local SellingRate, SellingType = nil, nil

--     if not SellingRate then 
--         if not Config.SellingRate[serverHour].Default then
--             if Config.SellingRate[serverHour].Increase ~= 0 then
--                 SellingType = 'Increase'
--                 SellingRate = Config.SellingRate[serverHour].Increase
--             end
--             if Config.SellingRate[serverHour].Decrease ~= 0 then
--                 SellingType = 'Decrease'
--                 SellingRate = Config.SellingRate[serverHour].Decrease
--             end
--         else
--             SellingType = 'Default'
--             SellingRate = 0
--         end
--     end

--     print(SellingRate)

--     local TotalPrice = amount * price
--     local TotalPriceText = format_int(amount * price)
--     local SellingPrice = TotalPrice
--     vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(amount, fishName, TotalPriceText))

--     if SellingType ~= 'Default' then
--         if SellingType == 'Increase' then   
--             local TotalSellingRate = format_int((1 + SellingRate / 100))
--             SellingPrice = math.floor(TotalPrice*TotalSellingRate)

--             vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~g~[Selling Rate]~s~ Đã cộng thêm ~g~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
--         end
--         if SellingType == 'Decrease' then   
--             local TotalSellingRate = format_int((1 - SellingRate / 100))
--             SellingPrice = math.floor(TotalPrice*TotalSellingRate)

--             vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~r~[Selling Rate]~s~ Đã trừ đi ~r~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
--         end
--     end

--     print(TotalPrice, TotalSellingRate)
--     exports['vteam_2dtext']:Show2DText('+$'..format_int(SellingPrice))
--     vfunc:GivePlayerCash(GetPlayerServerId(PlayerId()), SellingPrice)

-- end)

RegisterNUICallback('fishing-sell-fish', function(data, cb)

    local playerId = GetPlayerServerId(PlayerId())

    if ResellFish > 0 then return exports.core_function:Notify(playerId,  5000, 'error', 'Bán cá thất bại', ('Bạn cần phải chờ %s giây nữa mới có thể bán cá.'):format(ResellFish))  end


    NUI:ShowFishFromType(data.type, tonumber(data.id), data.inBoat)

    local playerId = GetPlayerServerId(PlayerId())
    
    local fishTag = data.tag
    local fishName = data.name
    local price = tonumber(data.price)
    local amount = tonumber(data.amount)

    local count =  exports.ox_inventory:GetItemCount(fishTag)
    if count == 0 then return vfunc:SendErrorMessage(playerId, ("Bạn ~r~cần có ít nhất 1 con cá ~s~~w~ để có thể bán."):format(fishName)) end
    if count < tonumber(data.amount) then return vfunc:SendErrorMessage(playerId, ("Bạn ~r~không có đủ %s cá ~s~~w~ để bán."):format(tonumber(data.amount), fishName)) end

    local beforeMoney = exports.ox_inventory:GetItemCount('money')
    local info = ('**[PLAYER STATS]**\nTiền mặt trước khi bán: **$%s**\n'):format(int(beforeMoney))


    local bInv = '[Inventory trước khi bán]\n'
    for i, v in pairs(exports.ox_inventory:GetPlayerItems()) do
        bInv = ('%sItem: %s - Count: %s\n'):format(bInv, v.label, v.count)
    end


    TriggerServerEvent('FishSell:server:RemoveItem', playerId, fishTag, amount)

    local serverHour = lib.callback.await('Fishing:callback:GetServerTime', source)
    local SellingRate, SellingType = nil, nil

    if not SellingRate then 
        if not Config.SellingRate[serverHour].Default then
            if Config.SellingRate[serverHour].Increase ~= 0 then
                SellingType = 'Increase'
                SellingRate = Config.SellingRate[serverHour].Increase
            end
            if Config.SellingRate[serverHour].Decrease ~= 0 then
                SellingType = 'Decrease'
                SellingRate = Config.SellingRate[serverHour].Decrease
            end
        else
            SellingType = 'Default'
            SellingRate = 0
        end
    end

    local TotalPrice = amount * price
    local TotalPriceText = format_int(amount * price)
    -- local SellingPrice = TotalPrice
    -- -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(amount, fishName, TotalPriceText))

    -- if SellingType ~= 'Default' then
    --     if SellingType == 'Increase' then   
    --         local TotalSellingRate = format_int((1 + SellingRate / 100))
    --         SellingPrice = math.floor(TotalPrice*TotalSellingRate)

    --         -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~g~[Selling Rate]~s~ Đã cộng thêm ~g~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
    --     end
    --     if SellingType == 'Decrease' then   
    --         local TotalSellingRate = format_int((1 - SellingRate / 100))
    --         SellingPrice = math.floor(TotalPrice*TotalSellingRate)

    --         -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~r~[Selling Rate]~s~ Đã trừ đi ~r~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
    --     end
    -- end
    -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(amount, fishName, format_int(SellingPrice)))
    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(amount, fishName, format_int(TotalPrice)))


    exports['vteam_2dtext']:Show2DText('+$'..format_int(TotalPrice))
    TriggerServerEvent('FishSell:server:GiveCash', GetPlayerServerId(PlayerId()), TotalPrice)

    Wait(1000)
    local aInv = '[Inventory sau khi bán]\n'
    for i, v in pairs(exports.ox_inventory:GetPlayerItems()) do
        aInv = ('%sItem: %s - Count: %s\n'):format(aInv, v.label, v.count)
    end

    local content = ('Fish: **%s** - Price: **%s** - Amount: **%s**\n'):format(fishName, int(price), amount)
    
    sum = beforeMoney + SellingPrice
    info = ('%sTiền mặt sau khi bán: **$%s**\nSố tiền thu được: **$%s**\n\n'):format(info, int(sum), int(sum-beforeMoney))
    TriggerServerEvent('AdminLog:server:FishingLog', 14597727, LocalPlayer.state.playerName ..' - Sell Fish', ('%s%s\n%s\n\n%s'):format(info,content, bInv, aInv))

    exports['vteam_2dtext']:Show2DText('~r~-'.. amount .. ' ' .. fishName)

    ResellFish = 6
    while ResellFish > 0 do
        Wait(1000)
        ResellFish = ResellFish - 1
    end
    cb('ok')
end)

RegisterNUICallback('fishing-sell-all-fish', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())

    if ResellFish > 0 then return exports.core_function:Notify(playerId,  5000, 'error', 'Bán cá thất bại', ('Bạn ~r~cần phải chờ %s giây nữa~w~ mới có thể bán cá.'):format(ResellFish))  end

    local vfunc = exports.core_function
    if data.inBoat then
        ESX.TriggerServerCallback('FishSell:server:GetDataFromId', function(cb)
            if cb then
                local boatId = GetVehiclePedIsIn(PlayerPedId(), false)
                local vehicleProp = ESX.Game.GetVehicleProperties(boatId)

                ESX.TriggerServerCallback('FishSell:server:GetBoatItems', function(boatData)

                    local fishData = {}
                    if data.type == 'casual' then fishData = json.decode(cb[1].CasualFish) end
                    if data.type == 'mid' then fishData = json.decode(cb[1].MidFish) end
                    if data.type == 'top' then fishData = json.decode(cb[1].TopFish) end
        
                    local myFish = {}
                    for d, v in ipairs(fishData) do
                        if v.price > 0 then
                            for _, inv in pairs(boatData.items) do
                                if inv.name == v.tag and inv.count > 0 then
                                    table.insert(myFish, {tag = v.tag, name = v.fishName, price = v.price, amount = inv.count})
                                end
                            end
                        end
                    end
                    if myFish == '[]' then return vfunc:SendErrorMessage(playerId, 'Cốp thuyền này ~r~không có cá~w~.') end
                    local total = {price = 0, fish = 0}

                    local beforeMoney = exports.ox_inventory:GetItemCount('money')
                    local info = ('**[PLAYER STATS]**\nTiền mặt trước khi bán: **$%s**\n'):format(int(beforeMoney))

                    local content = ''
                    for i, fish in ipairs(myFish) do
                        vfunc:SendClientMessage(playerId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ trong cốp thuyền với giá ~b~$%s~w~."):format(fish.amount, fish.name, format_int(fish.amount * fish.price)))
                        total.fish = total.fish + fish.amount
                        total.price = total.price + (fish.amount * fish.price)
                        TriggerServerEvent('FishSell:server:RemoteItemFromBoat', vehicleProp.plate, fish.tag, fish.amount)

                        content = ('%sFish: **%s** - Price: **%s** - Amount: **%s**\n'):format(content, fish.name, int(fish.price), fish.amount)
                    end
                    
                    vfunc:SendClientMessage(playerId, 255, 255, 255, ("~b~[Sell Fish]~w~ Tổng bán được: ~b~$%s~w~/~b~%s~w~ con cá."):format(format_int(total.price), total.fish))
            
                    TriggerServerEvent('FishSell:server:GiveCash', playerId, math.floor(total.price))

                    sum = beforeMoney+total.price
                    info = ('%sTiền mặt sau khi bán: **$%s**\nSố tiền thu được: **$%s**\n\n'):format(info, int(sum), int(sum-beforeMoney))
                    TriggerServerEvent('AdminLog:server:FishingLog', 8512365, LocalPlayer.state.playerName ..' - Sell All Fish (onFoot)', ('%s%s'):format(info,content))

                    SetNuiFocus(false, false)
                    SendNUIMessage({
                        clear = true,
                        display = false,
                    })
                    ResellFish = 6
                    while ResellFish > 0 do
                        Wait(1000)
                        ResellFish = ResellFish - 1
                    end
                end, vehicleProp.plate)

            end
        end, tonumber(data.id))
    else
        ESX.TriggerServerCallback('FishSell:server:GetDataFromId', function(cb)
            local fishData = {}
            if data.type == 'casual' then fishData = json.decode(cb[1].CasualFish) end
            if data.type == 'mid' then fishData = json.decode(cb[1].MidFish) end
            if data.type == 'top' then fishData = json.decode(cb[1].TopFish) end
    

            local serverHour = lib.callback.await('Fishing:callback:GetServerTime', source)
            local SellingRate, SellingType = nil, nil

            if not SellingRate then 
                if not Config.SellingRate[serverHour].Default then
                    if Config.SellingRate[serverHour].Increase ~= 0 then
                        SellingType = 'Increase'
                        SellingRate = Config.SellingRate[serverHour].Increase
                    end
                    if Config.SellingRate[serverHour].Decrease ~= 0 then
                        SellingType = 'Decrease'
                        SellingRate = Config.SellingRate[serverHour].Decrease
                    end
                else
                    SellingType = 'Default'
                    SellingRate = 0
                end
            end

            local myFish = {}
            for i, v in ipairs(fishData) do
                if v.price > 0 then
                    if exports.ox_inventory:GetItemCount(v.tag) > 0 then
                        table.insert(myFish, {tag = v.tag, name = v.fishName, price = v.price, amount = exports.ox_inventory:GetItemCount(v.tag)}) 
                    end
                end
            end

            local total = {price = 0, fish = 0}
            local TotalFish = 0
            local TotalPrice = 0
            local TotalPriceText = format_int(0)
            local SellingPrice = 0
            
            local content = ''

            local beforeMoney = exports.ox_inventory:GetItemCount('money')
            local info = ('**[PLAYER STATS]**\nTiền mặt trước khi bán: **$%s**\n'):format(int(beforeMoney))

            for i, fish in ipairs(myFish) do
                TriggerServerEvent('sellFish:server:RemoveItem', playerId, fish.tag, fish.amount)
                TotalFish = total.fish + fish.amount
                TotalPrice = TotalPrice + (fish.amount * fish.price)

                content = ('%sFish: **%s** - Price: **$%s** - Amount: **%s**\n'):format(content, fish.name, int(fish.price), fish.amount)
                
                vfunc:SendClientMessage(playerId, 255, 255, 255, ("~b~[Sell Fish]~w~ Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(fish.amount, fish.name, format_int(TotalPrice)))
            end

            -- if SellingType ~= 'Default' then
            --     if SellingType == 'Increase' then   
            --         local TotalSellingRate = format_int((1 + SellingRate / 100))
            --         SellingPrice = math.floor(TotalPrice*TotalSellingRate)

            --         -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~g~[Selling Rate]~s~ Đã cộng thêm ~g~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
            --     end
            --     if SellingType == 'Decrease' then   
            --         local TotalSellingRate = format_int((1 - SellingRate / 100))
            --         SellingPrice = math.floor(TotalPrice*TotalSellingRate)

            --         -- vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~r~[Selling Rate]~s~ Đã trừ đi ~r~%s%%~s~ vào thời điểm này khi bán cá, thực nhận: ~b~$%s~s~."):format(SellingRate, format_int(SellingPrice)))
            --     end
            -- end

            vfunc:SendClientMessage(playerId, 255, 255, 255, ("~b~[Sell Fish]~w~ Tổng bán được: ~b~$%s~w~/~b~%s~w~ con cá."):format(format_int(TotalPrice), TotalFish))


            TriggerServerEvent('FishSell:server:GiveCash', playerId, TotalPrice)

            sum = beforeMoney+TotalPrice
            info = ('%sTiền mặt sau khi bán: **$%s**\nSố tiền thu được: **$%s**\n\n'):format(info, int(sum), int(sum-beforeMoney))
            TriggerServerEvent('AdminLog:server:FishingLog', 8512365, LocalPlayer.state.playerName ..' - Sell All Fish (onFoot)', ('%s%s'):format(info,content))

            -- NUI:ShowFishFromType(data.type, tonumber(data.id), data.inBoat)
            SetNuiFocus(false, false)
            SendNUIMessage({
                clear = true,
                display = false,
            })
            ResellFish = 6
            while ResellFish > 0 do
                Wait(1000)
                ResellFish = ResellFish - 1
            end
        end, data.id)
    end
    cb('ok')
end)

function NUI:ShowFindCoords()
    ESX.TriggerServerCallback('FishSell:server:GetSellZoneData', function(cb)
        SetNuiFocus(true, true)        
        SendNUIMessage({
            display = true,
            nav = true,
            type = 'find',
            count = #cb,
        })
        
        for _, v in ipairs(cb) do
            SendNUIMessage({
                display = true,
                nav = false,
                unknown = false,
                type = 'find',
                id = v.id,
                Casual = v.Casual,
                Mid = v.Mid,
                Top = v.Top,
                x = v.posX,
                y = v.posY,
                z = v.posZ,
                streetName =GetStreetNameFromHashKey(GetStreetNameAtCoord(v.posX, v.posX, v.posZ))
            })
        end
    end)
end

local Checkpoint = {
    Blips = nil,
    Coords = nil,
}

RegisterNUICallback('fishing-find-coords', function(data, cb)
    SetPlayerBlips('~r~<font face="Roboto">Địa điểm bán cá</font>', 358, 1, vector3(data.x, data.y, data.z))
    cb('ok')
end)

function SetPlayerBlips(title, icon, colour, coords)
    if Checkpoint.Blips then
        RemoveBlip(Checkpoint.Blips)
    end
    Checkpoint.Coords = coords 
    Checkpoint.Blips = AddBlipForCoord(Checkpoint.Coords)
    SetBlipSprite(Checkpoint.Blips, icon)
    SetBlipDisplay(Checkpoint.Blips, 4)
    SetBlipScale(Checkpoint.Blips, 1.0)
    SetBlipColour(Checkpoint.Blips, colour)
    SetBlipAsShortRange(Checkpoint.Blips, true)
    SetBlipRoute(Checkpoint.Blips, true)
    SetBlipRouteColour(Checkpoint.Blips, colour)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(title)
    EndTextCommandSetBlipName(Checkpoint.Blips)
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if Checkpoint.Blips ~= nil then
                local playerCoords = GetEntityCoords(PlayerPedId())
                local dist = #(Checkpoint.Coords - playerCoords)
                if dist < 100 then
                    if dist < 10 then
                        RemoveBlip(Checkpoint.Blips)
                        Checkpoint = {
                            Blips = nil,
                            Coords = nil,
                        }
                    end
                    DrawMarker(1, Checkpoint.Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 2.0, 2.0, 2.0, 204, 41, 41, 255, false, false, 2, true, false, false, false)
                    Sleep = 0
                end
            end
        end
        Wait(Sleep)
    end
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)
