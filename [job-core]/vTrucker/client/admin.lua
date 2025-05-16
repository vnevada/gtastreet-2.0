local playerId = GetPlayerServerId(PlayerId())
local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

Citizen.CreateThread(function()
    Wait(10000)
    if vlib:GetPlayerAdmin() > 0 then
        TriggerEvent('chat:addSuggestion', '/truckconfig', 'Dùng để điều chỉnh Order/Supply Point', {{ name="lựa chọn", help="Lựa chọn có sẵn: order, supply"}})
    end    
end)

RegisterCommand('truckconfig', function(source, args)
    if vlib:GetPlayerAdmin() < 5 then return vlib:noAccess(5) end

    if args[1] == nil then return vlib:ArgsNull('/truckconfig [order/supply]', 'Dùng để điều chỉnh Delivery/Supply Point.') end

    if args[1] == 'order' then
        ShowOrderEdit()
    elseif args[1] == 'supply' then
        ShowSupplyEdit()
    end
end)

function ShowOrderEdit()
    local elements = {
        head = {'#', 'Current Position', 'Items Order', 'Order Count', 'Price', 'Các thao tác bổ trợ'},
        rows = {}
    }

    local OrderData = lib.callback.await('Trucker:callback:GetOrders')

    for _, data in ipairs(OrderData) do
        table.insert(elements.rows, {
            data = {data.id},
            cols = {
                data.id, data.streetzone, data.items, data.stock, '$'..data.price, '{{Goto|button_goto}} {{Get|button_changePos}} {{Config|button_changeItem}} {{Remove|button_remove}}',
            }
        })
    end
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '', '', '', '{{Tạo thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'edit_order_data', elements, function(data, menu)
        if data.value == 'button_changePos' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])
                    
                    local pCoords = GetEntityCoords(PlayerPedId())
                    local zoneName = zones[GetNameOfZone(pCoords.x, pCoords.y, pCoords.z)]
                    local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(pCoords.x, pCoords.y, pCoords.z))

                    local Results = {
                        id = dataID,
                        zone = zoneName,
                        street = streetName,
                        coords = GetEntityCoords(PlayerPedId())
                    }
                    local res = lib.callback.await('Trucker:callback:SetOrderCoords', source, Results)

                    if res.success then
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~w~ Bạn đã cập nhật vị trí mới cho ~b~Truck Order #%s~w~ tại ~b~%s~w~, ~b~%s~w~.'):format(dataID, zoneName, streetName))
                        TriggerServerEvent('Trucker:server:SetOrderDataForAll')
                    else
                        vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
                    end
                    break
                end
            end
        elseif data.value == 'button_changeItem' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local input = lib.inputDialog('Thay đổi vật phẩm Order', {
                        {type = 'input', label = 'Name', description = 'Thiết lập tên doanh nghiệp - e.g. Davis Bar, 24/7 Vinewood...', min = 4, max = 16},
                        {type = 'input', label = 'Items Name', description = 'Thiết lập vật phẩm - e.g. Alcohol, Food, Drink, Clothing...', min = 4, max = 16},
                        {type = 'number', label = 'Stock Order', description = 'Số lượng cần Order (Giá trị số)', icon = 'hashtag'},
                        {type = 'number', label = 'Price', description = 'Giá tiền của 1 thùng', icon = 'dollar-sign'},
                    })
                    if not input then return end
                    
                    local dataID = json.encode(elements.rows[_].cols[1])
                    input = {
                        name  = input[1],
                        items = input[2],
                        stock = input[3],
                        price = input[4],
                        id    = dataID,
                    }

                    local res = lib.callback.await('Trucker:callback:UpdateOrderData', source, input)
                    
                    if res.success then
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~s~ Bạn đã cập nhật ~b~Truck Order #%s~s~ (~b~%s~s~).'):format(dataID, res.name))
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~Chi tiết về điều chỉnh:~s~ Vật phẩm ~b~%s~s~, ~b~%s ~s~stock, ~b~$%s~s~/ 1 thùng.'):format(res.items, res.stock, res.price))

                        TriggerNetEvent('Trucker:server:UpdateData', 'order')
                        menu.close()
                        ShowOrderEdit()
                    end
                    break
                end
            end
        elseif data.value == 'button_remove' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local alert = lib.alertDialog({
                        header = ('Xác nhận xóa bỏ Truck Order #%s'):format(elements.rows[_].cols[1]),
                        content = ('Bạn có muốn xóa bỏ Truck Order #%s  \nVật phẩm: %s  \nSố lượng Order: %s  \nVị trí: %s'):format(elements.rows[_].cols[1], elements.rows[_].cols[3], elements.rows[_].cols[4], elements.rows[_].cols[2]),
                        centered = true,
                        cancel = true
                    })
                    local dataID = json.encode(elements.rows[_].cols[1])
                    if alert == 'confirm' then
                        
                        local res = lib.callback.await('Trucker:callback:RemoveOrderData', source, dataID)

                        if res.success then
                            vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~w~ Bạn đã xóa ~b~Truck Order #%s~w~.'):format(dataID))
                            TriggerNetEvent('Trucker:server:UpdateData', 'order')
                            menu.close()
                            ShowOrderEdit()
                        else
                            vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
                        end
                    end
                    break
                end
            end
        elseif data.value == 'button_goto' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])
                    local res = lib.callback.await('Trucker:callback:GetDataOrderFromId', source, dataID)
                    
                    while not res do
                        res = lib.callback.await('Trucker:callback:GetDataOrderFromId', source, dataID)
                        Wait(100)
                    end

                    SetEntityCoords(PlayerPedId(), res[1].posX, res[1].posY, res[1].posZ)
                    break
                end
            end
        elseif data.value == 'button_create' then
            local res = lib.callback.await('Trucker:callback:CreateData', source, 'order', GetEntityCoords(PlayerPedId()))
            if res.success then
                menu.close()
                ShowOrderEdit()
                vlib:Notify(playerId, 6000, 'success', 'Tạo thành công')
            else
                vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end


function ShowSupplyEdit()
    local SupplyData = lib.callback.await('Trucker:callback:GetSupplies')
    local elements = {
        head = {'#', 'Current Position', 'Items Supply', 'Supply Count', 'Price', 'Các thao tác bổ trợ'},
        rows = {}
    }
    for _, data in ipairs(SupplyData) do
        table.insert(elements.rows, {
            data = {data.id},
            cols = {
                data.id, data.streetzone, data.items, data.stock, '$'..data.price,'{{Goto|button_goto}} {{Get|button_changePos}} {{Config|button_changeItem}} {{Remove|button_remove}}',
            }
        })
    end
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '', '', '', '{{Tạo thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'edit_supply_data', elements, function(data, menu)
        if data.value == 'button_changePos' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local dataID = json.encode(elements.rows[_].cols[1])
                    local pCoords = GetEntityCoords(PlayerPedId())
                    local zoneName = zones[GetNameOfZone(pCoords.x, pCoords.y, pCoords.z)]
                    local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(pCoords.x, pCoords.y, pCoords.z))

                    local Results = {
                        id = dataID,
                        zone = zoneName,
                        street = streetName,
                        coords = pCoords
                    }
                    local res = lib.callback.await('Trucker:callback:SetSupplyCoords', source, Results)

                    if res.success then
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~w~ Bạn đã cập nhật vị trí mới cho ~b~Truck Supply #%s~w~ tại ~b~%s~w~, ~b~%s~w~.'):format(dataID, streetName, zoneName))
                        TriggerNetEvent('Trucker:server:UpdateData', 'supply')
                    else
                        vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
                    end
                    break
                end
            end
        elseif data.value == 'button_changeItem' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local input = lib.inputDialog('Thay đổi vật phẩm Supply', {
                        {type = 'input', label = 'Name', description = 'Thiết lập tên kho hàng - e.g. Ocean Docks, South Docks...', min = 4, max = 16},
                        {type = 'input', label = 'Items Name', description = 'Thiết lập vật phẩm - e.g. Alcohol, Food, Drink, Clothing...', min = 4, max = 16},
                        {type = 'number', label = 'Stock Supply', description = 'Số lượng muốn Supply (Giá trị số)', icon = 'hashtag'},
                        {type = 'number', label = 'Price', description = 'Giá tiền của 1 thùng', icon = 'dollar-sign'},
                    })
                    if not input then return end
                    
                    local dataID = json.encode(elements.rows[_].cols[1])
                    input = {
                        name  = input[1],
                        items = input[2],
                        stock = input[3],
                        price = input[4],
                        id    = dataID,
                    }

                    local res = lib.callback.await('Trucker:callback:UpdateSupplyData', source, input)
                    if not res then return print('Results = nil #1') end
                    if res.success == true then
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~s~ Bạn đã cập nhật ~b~Truck Supply #%s~s~ (~b~%s~s~).'):format(dataID, res.name))
                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~Chi tiết về điều chỉnh:~s~ Vật phẩm ~b~%s~s~, ~b~%s ~s~stock, ~b~$%s~s~/ 1 thùng.'):format(res.items, res.stock, res.price))
                        TriggerNetEvent('Trucker:server:UpdateData', 'supply')
                        menu.close()
                        ShowSupplyEdit(source)
                    end
                end
            end
        elseif data.value == 'button_remove' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local alert = lib.alertDialog({
                        header = ('Xác nhận xóa bỏ Truck Order #%s'):format(elements.rows[_].cols[1]),
                        content = ('Bạn có muốn xóa bỏ Truck Order #%s  \nVật phẩm: %s  \nSố lượng Order: %s  \nVị trí: %s'):format(elements.rows[_].cols[1], elements.rows[_].cols[3], elements.rows[_].cols[4], elements.rows[_].cols[2]),
                        centered = true,
                        cancel = true
                    })
                    local dataID = json.encode(elements.rows[_].cols[1])
                    if alert == 'confirm' then
                        
                        local res = lib.callback.await('Trucker:callback:RemoveSupplyData', source, dataID)

                        if res.success then
                            vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~Truck Config:~w~ Bạn đã xóa ~b~Truck Supply #%s~w~.'):format(dataID))
                            TriggerNetEvent('Trucker:server:UpdateData', 'supply')
                            menu.close()
                            ShowOrderEdit()
                        else
                            vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
                        end
                    end
                    break
                end
            end
        elseif data.value == 'button_goto' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])

                    local res = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, dataID)
                    
                    while not res do
                        res = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, dataID)
                        Wait(100)
                    end

                    SetEntityCoords(PlayerPedId(), res[1].posX, res[1].posY, res[1].posZ)
                    break
                end
            end
        elseif data.value == 'button_create' then
            local res = lib.callback.await('Trucker:callback:CreateData', source, 'supply', GetEntityCoords(PlayerPedId()))
            if res.success then
                menu.close()
                ShowSupplyEdit(source)
                vlib:Notify(playerId, 6000, 'success', 'Tạo thành công')
            else
                vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...')
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end