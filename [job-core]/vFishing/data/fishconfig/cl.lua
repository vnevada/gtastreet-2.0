Alocal vfunc = exports.core_function
local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

local SellFishData = {}

RegisterNetEvent('Fishing:client:UpdateData', function(data)
    SelLFishData = data
end)

local FishingSellBlip = {}
Citizen.CreateThread(function()
    Data = lib.callback.await('Fishing:server:GetData')
    for i, v in pairs(Data) do
        FishingSellBlip[i] = AddBlipForCoord(vector3(v.posX, v.posY, v.posZ))
        SetBlipSprite(FishingSellBlip[i], 317)
        SetBlipDisplay(FishingSellBlip[i], 4)
        SetBlipScale(FishingSellBlip[i], 0.7)
        SetBlipColour(FishingSellBlip[i], 5)
        SetBlipAsShortRange(FishingSellBlip[i], true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('<font face="Roboto">Địa điểm bán cá</font>')
        EndTextCommandSetBlipName(FishingSellBlip[i])
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if json.encode(SellFishData) == '[]' then
                SellFishData = lib.callback.await('Fishing:server:GetData')
            end
            for i=1, #SellFishData, 1 do
                local playerPed = PlayerPedId()
                local coords = GetEntityCoords(playerPed)
                local SellFishCoords = vector3(SellFishData[i].posX, SellFishData[i].posY, SellFishData[i].posZ)
                local distance = #(coords - SellFishCoords)
                Sleep = 1000
                if distance < 30 then
                    Sleep = 4
                    if distance < 10 then
                        local fishType = ''
                        if SellFishData[i].Casual == 1 then fishType = 'Casual' end
                        if SellFishData[i].Mid    == 1 then
                            if fishType == '' then
                                fishType = ('Mid'):format(fishType)
                            else
                                fishType = ('%s~w~,~p~ Mid'):format(fishType)
                            end
                        end
                        if SellFishData[i].Top    == 1 then
                            if fishType == '' then
                                fishType = ('Top'):format(fishType)
                            else
                                fishType = ('%s~w~,~p~ Top '):format(fishType)
                            end
                        end
                        Draw3DText(SellFishCoords, ('~p~Địa điểm bán cá~w~ (#%s)~n~Thu mua loại: ~p~%s~n~/sellfish~n~'):format(SellFishData[i].id, fishType))
                    end DrawMarker(1, SellFishCoords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 73, 16, 148, 120, false, true, 2, false, nil, nil, false)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterCommand('fishconfig', function(source)
    source = cache.serverId
    if vfunc:GetPlayerAdmin() < 5 then return vfunc:noAccess(5) end
    ShowSellFishData(source)
end)

function ShowSellFishData(source)
    local elements = {
        head = {'#', 'Các thao tác bổ trợ'},
        rows = {}
    }

    local sellFishData = lib.callback.await('Fishing:server:GetData')

    for _, i in ipairs(sellFishData) do
        table.insert(elements.rows, {
            data = {sellFishData[_].id},
            cols = {
                'Địa điểm bán cá #' .. sellFishData[_].id, '{{Goto|button_goto}} {{Get|button_changePos}} {{Config|button_config}} {{Remove|button_remove}}',
            }
        })
    end
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '{{Tạo thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'sellFishZone_data', elements, function(data, menu)
        if data.value == 'button_create' then
            TriggerServerEvent('sellFishData:server:CreatePoint', source)
            menu.close()
            Wait(100)
            ShowSellFishData(source)
        elseif data.value == 'button_remove' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local alert = lib.alertDialog({
                        header = ('Xác nhận xóa bỏ Sell Fish Zone #%s'):format(elements.rows[_].cols[1]),
                        content = ('Bạn có muốn xóa bỏ Sell Fish Zone #%s'):format(elements.rows[_].cols[1]),
                        centered = true,
                        cancel = true
                    })
                    local dataID = json.encode(elements.rows[_].data[1])
                    if alert == 'confirm' then
                        ESX.TriggerServerCallback('sellFishData:server:RemoveData', function(cb)
                            if cb.results then
                                exports['core_function']:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~Fish Data~w~:~w~ Bạn đã xóa ~b~Sell Fish Zone #%s~w~.'):format(dataID))
                                menu.close()
                                ShowSellFishData(source)
                                TriggerServerEvent('Fishing:server:UpdateDataToAll')
                            end
                        end, dataID)
                    end
                    break
                end
            end
        elseif data.value == 'button_goto' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])
                    ESX.TriggerServerCallback('sellFishData:server:SetPlayerPos', function(cb)
                        if cb.results then
                            SetEntityCoords(GetPlayerPed(cache.playerId), cb.x, cb.y, cb.z)
                            menu.close()
                            ShowSellFishData(source)
                            TriggerServerEvent('Fishing:server:UpdateDataToAll')
                        end
                    end, data.data)
                    break
                end
            end
        elseif data.value == 'button_changePos' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local dataID = json.encode(elements.rows[_].data[1])
                    local playerCoords = GetEntityCoords(GetPlayerPed(cache.playerId))
                    ESX.TriggerServerCallback('sellFishData:server:UpdatePosition', function(cb)
                        if cb.results then
                            exports['core_function']:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~Fish Zone Data:~w~ Bạn đã cập nhật vị trí mới cho ~b~Fish Zone Data #%s~w~.'):format(dataID, street, zone))
                            TriggerServerEvent('Fishing:server:UpdateDataToAll')
                        end
                    end, dataID, playerCoords)
                    break
                end
            end
        elseif data.value == 'button_config' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].data[1])
                    ConfigFish(source, dataID)
                    break
                end
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end

function ConfigFish(source, dataID)
    TriggerServerEvent('Fishing:server:UpdateDataToAll')
    local elements = {
        head = {'Loại cá', 'Tình trạng', 'Các thao tác bổ trợ'},
        rows = {}
    }

    local ConfigFishData = lib.callback.await('Fishing:server:GetDataFromId', source, dataID)

    print(ConfigFishData[1].Casual)

    local casualStatus, midStatus, topStatus = 'Đã tắt', 'Đã tắt', 'Đã tắt'
    if ConfigFishData[1].Casual == 1 then casualStatus = ('%s'):format('Đang mở') end
    if ConfigFishData[1].Mid == 1 then midStatus = ('%s'):format('Đang mở') end
    if ConfigFishData[1].Top == 1 then topStatus = ('%s'):format('Đang mở') end
    table.insert(elements.rows, {
        data = {},
        cols = {
            'Casual', casualStatus, '{{Config|config_casual}} {{Export Chatlog|ExportChatCasual}} {{Enable/Disable|CasualStatus}}',
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
            'Mid', midStatus, '{{Config|config_mid}} {{Export Chatlog|ExportChatMid}} {{Enable/Disable|MidStatus}}',
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
            'Top', topStatus, '{{Config|config_top}} {{Export Chatlog|ExportChatTop}} {{Enable/Disable|TopStatus}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'configFishZone_data', elements, function(data, menu)
        if data.value == 'config_casual' then
            local input = lib.inputDialog('Thay đổi vật phẩm Order', {
                { 
                    type = 'select', 
                    label = 'Lựa chọn cá', 
                    options = {        
                        { value = 'fish_seabass',       label = "Cá chẽm" },
                        { value = 'fish_stripedbass',   label = "Cá vược vằn" },
                        { value = 'fish_salmon',        label = "Cá hồi" },
                        { value = 'fish_scad',          label = "Cá nục" },
                        { value = 'fish_smelt',         label = "Cá đục" },
                        { value = 'fish_urbanmyth',     label = "Cá mập con" },
                        { value = 'fish_mackerel',      label = "Cá thu" },
                        { value = 'fish_sardine',       label = "Cá mòi" },
                        { value = 'fish_halibut',       label = "Cá lưỡi trâu" },
                        { value = 'fish_rockfish',      label = "Cá mú" },
                        { value = 'fish_anchovy',       label = "Cá cơm" },
                        { value = 'fish_whitecroaker',  label = "Cá đù trắng" },
                    }
                }
                {type = 'number', label = 'Price', description = 'Vui lòng nhập giá tiền là giá trị số - e.g. 100, 200', icon = 'dollar-sign'},
            })
            if not input then return end

            local dataInput = {
                tag = input[1],
                price = input[2]
            }

            ESX.TriggerServerCallback('sellFishData:server:SetFishData', function(cb)
                if cb.results then
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Fish Data~w~: Bạn đã cập nhật giá cho cá ~b~%s~w~ thành ~b~$%s~w~."):format(cb.fishName, cb.price))
                    TriggerServerEvent('Fishing:server:UpdateDataToAll')
                end
            end, dataID, dataInput, 'Casual')

        elseif data.value == 'ExportChatCasual' then
            ESX.TriggerServerCallback('sellFishData:server:GetFishData', function(cb)
                print(json.encode(cb.CasualFish))
                vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~s~------------ ~s~THÔNG KÊ CÁ ~b~CASUAL~s~ TẠI ĐIỂM BÁN CÁ ~b~#%s~s~ ------------'):format(dataID))

                local decode = json.decode(cb.CasualFish)
                print(json.encode(decode))
                for i, v in ipairs(json.decode(cb.CasualFish)) do
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~%s~s~ - Price: ~b~$%s'):format(json.encode(v.fishName):gsub("\"", ""), json.encode(v.price)))
                end
                TriggerServerEvent('Fishing:server:UpdateDataToAll')
            end, dataID)
        elseif data.value == 'CasualStatus' then
            ESX.TriggerServerCallback('sellFishData:server:UpdateStatus', function(cb)
                if cb then
                    menu.close()
                    ConfigFish(source, dataID)
                end
            end, dataID, 'Casual')
        elseif data.value == 'config_mid' then
            local input = lib.inputDialog('Thay đổi vật phẩm Order', {
                { type = 'select', label = 'Lựa chọn cá', options = {
                        { value = 'fish_yellowtailamberjack',   label = 'Cá cam' },
                        { value = 'fish_lingcod',               label = 'Cá mú bông' },
                        { value = 'fish_whiteseabass',          label = 'Cá đù'},
                    }
                },
                {type = 'number', label = 'Price', description = 'Vui lòng nhập giá tiền là giá trị số - e.g. 100, 200', icon = 'dollar-sign'},
            })
            if not input then return end

            local dataInput = {
                tag = input[1],
                price = input[2]
            }

            ESX.TriggerServerCallback('sellFishData:server:SetFishData', function(cb)
                if cb.results then
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Fish Data~w~: Bạn đã cập nhật giá cho cá ~b~%s~w~ thành ~b~$%s~w~."):format(cb.fishName, cb.price))
                    TriggerServerEvent('Fishing:server:UpdateDataToAll')
                end
            end, dataID, dataInput, 'Mid')
    
        elseif data.value == 'ExportChatMid' then
            ESX.TriggerServerCallback('sellFishData:server:GetFishData', function(cb)
                vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~s~------------ ~s~THÔNG KÊ CÁ ~b~MID~s~ TẠI ĐIỂM BÁN CÁ ~b~#%s~s~ ------------'):format(dataID))
                for i, v in ipairs(cb.MidFish) do
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~%s~s~ - Price: ~b~$%s'):format(json.encode(v.fishName):gsub("\"", ""), json.encode(v.price)))
                end
                TriggerServerEvent('Fishing:server:UpdateDataToAll')
            end, dataID)
        elseif data.value == 'MidStatus' then
            ESX.TriggerServerCallback('sellFishData:server:UpdateStatus', function(cb)
                if cb then
                    menu.close()
                    ConfigFish(source, dataID)
                end
            end, dataID, 'Mid')
        elseif data.value == 'config_top' then
            local input = lib.inputDialog('Thay đổi vật phẩm Order', {
                { type = 'select', label = 'Lựa chọn cá', options = {
                        { value = 'fish_shark',   label = 'Cá mập con' },
                        { value = 'fish_tuna',    label = 'Cá ngừ đại dương' },
                    }
                },
                {type = 'number', label = 'Price', description = 'Vui lòng nhập giá tiền là giá trị số - e.g. 100, 200', icon = 'dollar-sign'},
            })
            if not input then return end

            local dataInput = {
                tag = input[1],
                price = input[2]
            }

            ESX.TriggerServerCallback('sellFishData:server:SetFishData', function(cb)
                if cb.results then
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Fish Data~w~: Bạn đã cập nhật giá cho cá ~b~%s~w~ thành ~b~$%s~w~."):format(cb.fishName, cb.price))
                    TriggerServerEvent('Fishing:server:UpdateDataToAll')
                end
            end, dataID, dataInput, 'Top')
    
        elseif data.value == 'ExportChatTop' then
            ESX.TriggerServerCallback('sellFishData:server:GetFishData', function(cb)
                vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~s~------------ ~s~THÔNG KÊ CÁ ~b~TOP~s~ TẠI ĐIỂM BÁN CÁ ~b~#%s~s~ ------------'):format(dataID))
                for i, v in ipairs(cb.TopFish) do
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~%s~s~ - Price: ~b~$%s'):format(json.encode(v.fishName):gsub("\"", ""), json.encode(v.price)))
                end
                TriggerServerEvent('Fishing:server:UpdateDataToAll')
            end, dataID)
        elseif data.value == 'TopStatus' then
            ESX.TriggerServerCallback('sellFishData:server:UpdateStatus', function(cb)
                if cb then
                    menu.close()
                    ConfigFish(source, dataID)
                end
            end, dataID, 'Top')
        end
    end, function(data, menu)
        menu.close()
    end)
end

-- RegisterCommand('sellfish', function(source, args)
--     MainSellFishMenu(cache.serverId)
-- end)

function MainSellFishMenu(playerId)
    local elements = {
        head = {'Lựa chọn'},
        rows = {}
    }
    
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Tìm vị trí bán cá|buttonvalue1}} {{Bán cá|buttonvalue2}}',
        }
    })
    
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'select_mainmenu_sellfish', elements, function(data, menu)
        if data.value == 'buttonvalue1' then
            ShowMenuSellFishPoint(playerId)
        elseif data.value == 'buttonvalue2' then
            ShowSelectOptionSell(playerId)
        end
    end, function(data, menu)
        menu.close()
    end)
end

function ShowSelectOptionSell(playerId)
    local elements = {
        head = {'Lựa chọn phương thức bán cá'},
        rows = {}
    }
    
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Cá trong túi đồ|button_fishInventory}} {{Cá trên Thuyền|button_fishVehicleInventory}}',
        }
    })
    
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'select_option_sellfish', elements, function(data, menu)
        if data.value == 'button_fishInventory' then
            for i=1, #SellFishData, 1 do
                local playerPed = PlayerPedId()
                local coords = GetEntityCoords(playerPed)
                local SellFishCoords = vector3(SellFishData[i].posX, SellFishData[i].posY, SellFishData[i].posZ)
                local distance = #(coords - SellFishCoords)
                if distance < 10.1 then
                    ShowPlayerMenuSellFish(playerId, SellFishData[i].id, 'player')
                end
            end
        elseif data.value == 'button_fishVehicleInventory' then
            for i=1, #SellFishData, 1 do
                local playerPed = PlayerPedId()
                local coords = GetEntityCoords(playerPed)
                local SellFishCoords = vector3(SellFishData[i].posX, SellFishData[i].posY, SellFishData[i].posZ)
                local distance = #(coords - SellFishCoords)
                if distance < 25.0 then
                    ShowPlayerMenuSellFish(playerId, SellFishData[i].id, 'glovebox')
                end
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end

function ShowPlayerMenuSellFish(playerId, dataID, sellOption)

    if sellOption == 'glovebox' then
        if not IsPedInAnyVehicle(PlayerPedId(), false) then
            return vfunc:SendClientMessage(cache.serverId, 255, 255, 255,"~r~Warning~w~: Bạn ~r~cần phải điều khiển thuyền Tropic hoặc Tug~w~ mới có thể thực hiện lựa chọn này.")
        else
            local vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(GetVehiclePedIsIn(PlayerPedId(), false)))
            local allow = false
            if tostring(vehicleName) == 'TUG' then
                allow = true
            end
            if tostring(vehicleName) == 'TROPIC' then
                allow = true
            end

            if allow == false then
                return vfunc:SendClientMessage(cache.serverId, 255, 255, 255,"~r~Warning~w~: Bạn ~r~cần phải điều khiển thuyền Tropic hoặc Tug~w~ mới có thể thực hiện lựa chọn này.")
            end

        end
    end

    local elements = {
        head = {'Loại cá', 'Các thao tác bổ trợ'},
        rows = {}
    }

    local ConfigFishData = lib.callback.await('Fishing:server:GetDataFromId', source, dataID)

    if ConfigFishData.Casual == 1 then
        table.insert(elements.rows, {
            data = {},
            cols = {
                'Casual', '{{Bán cá|button_sellCasual}}',
            }
        })
    end
    if ConfigFishData.Mid == 1 then
        table.insert(elements.rows, {
            data = {},
            cols = {
                'Mid', '{{Bán cá|button_sellMid}}',
            }
        })
    end
    if ConfigFishData.Top == 1 then
        table.insert(elements.rows, {
            data = {},
            cols = {
                'Top', '{{Bán cá|button_sellTop}}',
            }
        })
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'sell_fish_menu', elements, function(data, menu)
        if data.value == 'button_sellCasual' then
            ShowMenuFishPrice(playerId, ConfigFishData.CasualFish, sellOption)
        elseif data.value == 'button_sellMid' then
            ShowMenuFishPrice(playerId, ConfigFishData.MidFish, sellOption)
        elseif data.value == 'button_sellTop' then
            ShowMenuFishPrice(playerId, ConfigFishData.TopFish, sellOption)
        end
    end, function(data, menu)
        menu.close()
    end)
end

function ShowMenuFishPrice(playerId, fishType, sellOption)
    local elements = {
        head = {'Tên cá', 'Giá', ''},
        rows = {}
    }

    local count = 0
    Fish = json.decode(fishType)
    for i, v in ipairs(Fish) do
        if v.price > 0 then
            if exports.ox_inventory:GetItemCount(v.tag) > 0 then
                count = count + 1
                table.insert(elements.rows, {
                    data = {v.tag, v.price, v.fishName},
                    cols = {
                        v.fishName, '$' .. v.price .. '/1 con', '{{Bán cá|button_sellFish}}',
                    }
                }) 
            end
        end
    end

    if count == 0 then
        table.insert(elements.rows, {
            data = {},
            cols = {
                '', 'Không có cá', '',
            }
        })
    elseif count > 1 then
        table.insert(elements.rows, {
            data = {},
            cols = {
                '', '', '{{Bán tất cả|button_SellAllFish}}',
            }
        }) 
    end
    

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'select_sellfish_menu', elements, function(data, menu)
        if data.value == 'button_SellAllFish' then
            if sellOption == 'player' then
                local myFish = {}
                Fish = json.decode(fishType)
                for i, v in ipairs(Fish) do
                    if v.price > 0 then
                        if exports.ox_inventory:GetItemCount(v.tag) > 0 then
                            table.insert(myFish, {tag = v.tag, name = v.fishName, price = v.price, amount = exports.ox_inventory:GetItemCount(v.tag)}) 
                        end
                    end
                end

                local total = {price = 0, fish = 0}
                for i, fish in ipairs(myFish) do
                    TriggerServerEvent('sellFish:server:RemoveItem', playerId, fish.tag, fish.amount)
                    vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Sell Fish~w~: Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(fish.amount, fish.name, format_int(fish.amount * fish.price)))
                    total.fish = total.fish + fish.amount
                    total.price = total.price + fish.price
                end
                vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Sell Fish~w~: Tổng bán được: ~b~$%s~w~/~b~%s~w~ con cá."):format(format_int(total.price), total.fish))

                exports['vteam_2dtext']:Show2DText('+$'..format_int(total.price))
                vfunc:GivePlayerCash(playerId, total.price)
                ESX.UI.Menu.CloseAll()
            end
        end
        if data.value == 'button_sellFish' then
            if sellOption == 'player' then
                local fishTag = data.data[1]
                local fishName = data.data[3]
                local count =  exports.ox_inventory:GetItemCount(fishTag)

                if count == 0 then return vfunc:SendClientMessage(cache.serverId, 255, 255, 255,("~r~Warning~w~: Bạn ~r~cần có ít nhất 1 con cá ~s~~w~ để có thể bán."):format(fishName)) end

                TriggerServerEvent('sellFish:server:RemoveItem', playerId, fishTag, count)
                vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Sell Fish~w~: Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(count, fishName, format_int(count * data.data[2])))
                exports['vteam_2dtext']:Show2DText('+$'..format_int(count * data.data[2]))
                vfunc:GivePlayerCash(playerId, count * data.data[2])
                Wait(500)

                if string.match(fishName, 'Cá hồi hồng') then
                    fishName = fishName:gsub("Cá hồi hồng", "Cá hoi hong")
                elseif string.match(fishName, 'Cá hồi') then
                    fishName = fishName:gsub("Cá hồi", "Cá hoi")
                elseif string.match(fishName, 'Cá vược miệng rộng') then
                    fishName = fishName:gsub("Cá vược miệng rộng", "Cá vuoc mieng rong")
                elseif string.match(fishName, 'Cá hồi suối') then
                    fishName = fishName:gsub("Cá hồi suối", "Cá hoi suoi")
                elseif string.match(fishName, 'Cá chẽm') then
                    fishName = fishName:gsub("Cá chẽm", "Cá chem")
                elseif string.match(fishName, 'Cá vuoc van') then
                    fishName = fishName:gsub("Cá vược vằn", "Cá vuoc van")
                elseif string.match(fishName, 'Cá trích Mỹ') then
                    fishName = fishName:gsub("Cá trích Mỹ", "Cá trích My")
                elseif string.match(fishName, 'Cá đù') then
                    fishName = fishName:gsub("Cá đù", "Cá du")
                elseif string.match(fishName, 'Cá ngừ đại dương') then
                    fishName = fishName:gsub("Cá ngừ đại dương", "Cá ngu dai duong")
                elseif string.match(fishName, 'Cá mập con') then
                    fishName = fishName:gsub("Cá mập con", "Cá map con")
                end
                exports['vteam_2dtext']:Show2DText('~r~-'.. count .. ' ' .. fishName)
                ESX.UI.Menu.CloseAll()
            end
            if sellOption == 'glovebox' then
                local fishTag = data.data[1]
                local fishName = data.data[3]

                local boatId = GetVehiclePedIsIn(PlayerPedId(), false)
                local vehicleProp = ESX.Game.GetVehicleProperties(boatId)

                if GetPedInVehicleSeat(boatId, -1) ~= PlayerPedId() then 
                    if cb.count == 0 then return vfunc:SendErrorMessage(cache.serverId, "Bạn ~r~cần ngồi ở ghế lái~w~ mới có thể bán cá trên thuyền.")
                    end
                    ESX.TriggerServerCallback('sellFish:server:GetBoatItems', function(cb)
                        if cb.count == 0 then return vfunc:SendErrorMessage(cache.serverId, "Bạn ~r~cần có ít nhất 1 con cá ~s~~w~ để có thể bán.")
                        else
                            vfunc:SendClientMessage(cache.serverId, 255, 255, 255, ("~b~Sell Fish~w~: Bạn đã bán ~b~%s~w~ con ~b~%s~w~ với giá ~b~$%s~w~."):format(cb.count, fishName, format_int(cb.count * data.data[2])))
                            exports['vteam_2dtext']:Show2DText('+$'..format_int(cb.count * data.data[2]))
                            Wait(500)
                            if string.match(fishName, 'Cá hồi hồng') then
                                fishName = fishName:gsub("Cá hồi hồng", "Cá hoi hong")
                            elseif string.match(fishName, 'Cá hồi') then
                                fishName = fishName:gsub("Cá hồi", "Cá hoi")
                            elseif string.match(fishName, 'Cá vược miệng rộng') then
                                fishName = fishName:gsub("Cá vược miệng rộng", "Cá vuoc mieng rong")
                            elseif string.match(fishName, 'Cá hồi suối') then
                                fishName = fishName:gsub("Cá hồi suối", "Cá hoi suoi")
                            elseif string.match(fishName, 'Cá chẽm') then
                                fishName = fishName:gsub("Cá chẽm", "Cá chem")
                            elseif string.match(fishName, 'Cá vuoc van') then
                                fishName = fishName:gsub("Cá vược vằn", "Cá vuoc van")
                            elseif string.match(fishName, 'Cá trích Mỹ') then
                                fishName = fishName:gsub("Cá trích Mỹ", "Cá trích My")
                            elseif string.match(fishName, 'Cá đù') then
                                fishName = fishName:gsub("Cá đù", "Cá du")
                            elseif string.match(fishName, 'Cá ngừ đại dương') then
                                fishName = fishName:gsub("Cá ngừ đại dương", "Cá ngu dai duong")
                            elseif string.match(fishName, 'Cá mập con') then
                                fishName = fishName:gsub("Cá mập con", "Cá map con")
                            end
                            exports['vteam_2dtext']:Show2DText('~r~-'..cb.count .. ' ' .. fishName)
                            ESX.UI.Menu.CloseAll()
                        end
                    end, vehicleProp.plate, fishTag)
                end
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end

local sellFishPoint = 0
local saveSellFishPoint = 0
local blip_sellFishPoint = true
local sellFishPointBlip = nil

function ShowMenuSellFishPoint(playerId)
    local elements = {
        head = {'Vị trí bán cá có sẵn'},
        rows = {}
    }
    
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Địa điểm bán cá dành cho người trên bờ|buttonvalue1}} {{Địa điểm bán cá dành cho thuyền|buttonvalue2}}',
        }
    })
    
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'select_sellfish_point', elements, function(data, menu)
        if data.value == 'buttonvalue1' then
            sellFishPoint = 1
            ESX.UI.Menu.CloseAll()
        elseif data.value == 'buttonvalue2' then
            sellFishPoint = 2
            ESX.UI.Menu.CloseAll()
        end
    end, function(data, menu)
        menu.close()
    end)
end

function format_int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end