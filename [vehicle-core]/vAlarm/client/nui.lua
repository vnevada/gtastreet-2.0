local Client = {}
local vlib = exports.core_function    

local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)

local MechanicItem = {
    ['item-toolkit'] = {
        item        = 'toolkit',
        name        = 'Toolkit',
        price       = 50,
        description = 'Dùng để sửa chữa phương tiện'
    },
    ['item-carplay'] = {
        item        = 'carplay',
        name        = 'Car Play',
        price       = 1200,
        description = 'Dùng để lắp lên phương tiện'
    },
    ['item-carplay-installar'] = {
        item        = 'radioinstallar',
        name        = 'Car Play',
        price       = 2950,
        description = 'Bộ dụng cụ để lắp Car Play'
    },
}

local Whitelisted = {
    ['Jumon Martin'] = 2,
    ['Rafaelson Lamar'] = 2,
    ['Dasion Tran'] = 2,
    ['Damien Chou'] = 2,
    ['Jose Rodriguez'] = 2,

    ['Denni Hernandez'] = 1,
    ['YingYing Liao'] = 1,
    ['Roberto Karlos'] = 1,
    ['Roberto Shady'] = 1,
    ['Marucs Ethan'] = 1,
    ['Liam Sanchez'] = 1,
    ['Davis Maxie'] = 1,
}

function GetEntityType(vehicleId)
    local response = nil
    local type = {
        ['automobile'] = 'Xe 4 bánh',
        ['bike']       = 'Xe 2 bánh',
        ['boat']       = 'Thuyền',
        ['heli']       = 'Trực thăng',
        ['plane']      = 'Máy bay',
        ['submarine']  = 'Tàu ngầm',
        ['trailer']    = 'Trailer',
        ['train']      = 'Tàu hỏa'
    }
    if vehicleId then
        for data, value in pairs(type) do
            if GetVehicleType(vehicleId) == data then
                response = value
            end
        end
    end
    return response or 'Không xác định'
end

function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function GeneratorKey()
    local capital_letters = {"A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"}
    local numbers = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9}

    local length = 7

    local pass = ""
    local choice = 0

    for _ = 1, length do
        choice = math.random(3)
        if choice == 1 then
            pass = pass .. capital_letters[math.random(#capital_letters)]
        else
            pass = pass .. numbers[math.random(#numbers)]
        end
    end
    return pass
end

function GetItemData(item)
    local results = {}
    for i, v in pairs(MechanicItem) do
        if item == v.item then
            results = v
        end
    end
    return results
end

function GetPlayerWhitelist(playerName, level)
    local results = false
    for i, v in pairs(Whitelisted) do
        if i == playerName and v >= level then
            results = true
        end
    end
    return results
end

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.4)
    SetTextFont(6)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

RegisterCommand('mechanic', function(source)
    if GetPlayerWhitelist(LocalPlayer.state.playerName, 1) then
        Client.OpenAlarmMenu(GetVehiclePedIsIn(PlayerPedId()), false)
    else
        vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Bạn không đủ quyền hạn', 'Bạn cần phải đạt quyền hạn cao hơn để sử dụng hệ thống Đặt hàng của Mechanic.')
    end
end)

function Client.OpenAlarmMenu(vehicleId)  
    local PlayerData = {
        Permission = true,
    }
    local VehicleData = {}

    if vehicleId > 0 then
        VehicleData = {
            Name = GetVehicleName(vehicleId),
            Type = GetEntityType(vehicleId),
            EngineHealth = GetVehicleEngineHealth(vehicleId),
            BodyHealth   = GetVehicleBodyHealth(vehicleId),
            TankHealth   = GetVehiclePetrolTankHealth(vehicleId),
        }
    else
        VehicleData = {
            Name = 'Không xác định',
            Type = 'Không xác định',
            EngineHealth = 0,
            BodyHealth   = 0,
            TankHealth   = 0,
        }
    end

    local fuel = vCore.Vehicle.GetFuel(vehicleId)

    SendNUIMessage({
        display     = true,
        type        = 'information',
        permission  = PlayerData.Permission,

        vehicleName     = FirstToUpper(VehicleData.Name),
        vehicleType     = VehicleData.Type,
        vehicleHealth   = {
            total  = ('%.0f'):format(((VehicleData.EngineHealth+VehicleData.BodyHealth+VehicleData.TankHealth)/3000)*100) or 0,
            engine = ('%.0f'):format(VehicleData.EngineHealth/10),
            body   = ('%.0f'):format(VehicleData.BodyHealth/10),
            tank   = ('%.0f'):format(VehicleData.TankHealth/10),
        },
        vehicleFuel     = ('%.0f'):format(fuel),
        vehicleAlarm    = Entity(vehicleId).state.Alarm or 'Không có',

    })
    SetNuiFocus(true, true)
end

function Client.OpenOrderMenu()
    SendNUIMessage({
        display     = true,
        type        = 'order',
    })
end

RegisterNUICallback('select-menu', function(data, cb)
    if data.type == 'information' then
        Client.OpenAlarmMenu(GetVehiclePedIsIn(PlayerPedId()), false)
    elseif data.type == 'order' then
        if GetPlayerWhitelist(LocalPlayer.state.playerName, 2) then
            Client.OpenOrderMenu()
        else
            vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Bạn không đủ quyền hạn', 'Bạn cần phải đạt quyền hạn cao hơn để sử dụng hệ thống Đặt hàng của Mechanic.')
        end
    end
    cb('ok')
end)

RegisterNUICallback('order-item', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())
    local PassKey = GeneratorKey()

    local input = lib.inputDialog('Đặt hàng - Mechanic Garage', {
        {type = 'input', label = 'Vật phẩm', placeholder = FirstToUpper(data.item), disabled = true},
        {type = 'number', label = 'Số lượng', description = ('Hãy nhập số lượng bạn %s bạn cần đặt.'):format(data.item), icon = 'hashtag', required = true},
        {type = 'input', label = 'Pass Key', description = 'Đừng để người khác biết Pass Key đơn hàng của bạn!', placeholder = PassKey, icon = 'key', disabled = true},
        {type = 'input', label = 'Discount Code', description = 'Nhập mã giảm giá nếu có.', placeholder = 'MOD-xxxxxxxx', icon = 'tags'},
    })
       
    if not input then return end

    
    local bankAccount
    ESX.PlayerData = ESX.GetPlayerData()
    for i=1, #ESX.PlayerData.accounts, 1 do
        if ESX.PlayerData.accounts[i].name == 'bank' then
            bankAccount = ESX.PlayerData.accounts[i].money
            break
        end
    end

    if GetItemData(data.item).price * input[2] > exports.ox_inventory:GetItemCount('money') then
        if GetItemData(data.item).price * input[2] > bankAccount then 
            return vlib:Notify(playerId, 6000, 'error', 'Bạn không có đủ tiên', 'Bạn không có đủ tiền trong người hoặc ngân hàng để tiến hành Order vật phẩm.')
        else
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("VehicleAlarm:server:RemoveBankAccount", {
                    item  = data.item,
                    count = input[2],
                    price = GetItemData(data.item).price * input[2],
                }, _)
            else TriggerServerEvent("VehicleAlarm:server:RemoveBankAccount", {
                    item  = data.item,
                    count = input[2],
                    price = GetItemData(data.item).price * input[2],
                }, _)
            end
        end
    else
        vlib:FinePlayerCash(playerId, GetItemData(data.item).price * input[2])
    end

    local results = {
        item  = data.item,
        count = input[2],
        passkey = PassKey,
        price = GetItemData(data.item).price * input[2],
    }

    SendNUIMessage({
        display = false
    })
    SetNuiFocus(false, false)
    
    Client.StartOrder(results)
    cb('ok')
end)

RegisterNUICallback('close-menu', function(data, cb)
    SendNUIMessage({
        display = false
    })
    SetNuiFocus(false, false)
end)

if Config.Debug then
    RegisterCommand('vehicleDebug', function(source)
        local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
        print(GetDisplayNameFromVehicleModel(GetEntityModel(vehicleId)))

        for i = 1, 7 do
            print(RollDownWindow(vehicleId, i))
        end
    end)
end

function Client.StartOrder(data)
    local playerId = GetPlayerServerId(PlayerId())
    if lib.progressCircle({
        duration = 10000,
        position = 'bottom',
        useWhileDead = false,
        canCancel = true,
    })
    then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("VehicleAlarm:server:RegisterOrder", data)
        else TriggerServerEvent("VehicleAlarm:server:RegisterOrder", data)
        end
        
        local alert = lib.alertDialog({
            header = 'Copy Pass Key?',
            content = 'Bạn có muốn Copy Pass Key không?',
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Sao chép',
                cancel  = 'Không cần'
            }
        })
         
        if alert then
            lib.setClipboard(data.passkey)
        end

        vlib:Notify(playerId, 6000, 'success', 'Đặt hàng thành công', ('Bạn đã đặt thành công %s %s với giá là $%s.'):format(data.count, FirstToUpper(data.item), data.price))
        vlib:Notify(playerId, 15000, 'hint', 'Địa điểm lấy hàng', 'Hệ thống đã đưa bạn 1 vị trí nhận hàng trên Map. Hãy đến đó và sử dụng Pass Key để nhận hàng.')

        Client.SetStoragePoint()
    end
end

local Blips = {
    Data  = nil,
    Icon  = 568,
    Color =  78,
    Coords = vector3(-414.455, -2795.029, 6.000)
}

local Storage = {
    Interact = false,
    InteractPoint = 5.1,
    Percent = 0,
    FailCount = -1, 
}

function Client.SetStoragePoint()
    if Blips.Data then
        RemoveBlip(Blips.Data)
    end
    Blips.Data = AddBlipForCoord(Blips.Coords)
    SetBlipSprite(Blips.Data, Blips.Icon)
    SetBlipDisplay(Blips.Data, 4)
    SetBlipScale(Blips.Data, 1.0)
    SetBlipColour(Blips.Data, Blips.Color)
    SetBlipAsShortRange(Blips.Data, true)
    SetBlipRoute(Blips.Data, true)
    SetBlipRouteColour(Blips.Data, Blips.Color)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString('Mechanic Storage')
    EndTextCommandSetBlipName(Blips.Data)

    while true do
        Wait(5000)
        local playerCoords = GetEntityCoords(PlayerPedId())
        if #(Blips.Coords - playerCoords) < 10 then
            if Blips.Data then
                RemoveBlip(Blips.Data)
                return
            end
        end
    end
end

function Client.StorageInteract()
    if Storage.Percent > 1 and Storage.Percent < 6 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|~w~|||||||||||||||||||]')
    elseif Storage.Percent > 5 and Storage.Percent < 11 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||~w~||||||||||||||||||]')
    elseif Storage.Percent > 10 and Storage.Percent < 16 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||~w~|||||||||||||||||]')
    elseif Storage.Percent > 15 and Storage.Percent < 21 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||~w~||||||||||||||||]')

    elseif Storage.Percent > 20 and Storage.Percent < 26 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||~w~|||||||||||||||]')
    elseif Storage.Percent > 25 and Storage.Percent < 31 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||~w~||||||||||||||]')
    elseif Storage.Percent > 30 and Storage.Percent < 36 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||~w~|||||||||||||]')
    elseif Storage.Percent > 35 and Storage.Percent < 41 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||~w~||||||||||||]')
    elseif Storage.Percent > 40 and Storage.Percent < 46 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||~w~|||||||||||]')
    elseif Storage.Percent > 45 and Storage.Percent < 51 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||~w~||||||||||]')

    elseif Storage.Percent > 50 and Storage.Percent < 56 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||||~w~|||||||||]')
    elseif Storage.Percent > 55 and Storage.Percent < 61 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||||~w~||||||||]')
    elseif Storage.Percent > 60 and Storage.Percent < 66 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||||||~w~|||||||]')
    elseif Storage.Percent > 65 and Storage.Percent < 71 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||||||~w~||||||]')
    elseif Storage.Percent > 70 and Storage.Percent < 76 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||||||||~w~|||||]')
    elseif Storage.Percent > 75 and Storage.Percent < 81 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||||||||~w~||||]')
    elseif Storage.Percent > 80 and Storage.Percent < 86 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||||||||||~w~|||]')

    elseif Storage.Percent > 85 and Storage.Percent < 91 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||||||||||~w~||]')
    elseif Storage.Percent > 90 and Storage.Percent < 96 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~|||||||||||||||||||~w~|]')
    elseif Storage.Percent > 95 and Storage.Percent < 101 then
        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~g~||||||||||||||||||||~w~]')
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        local playerCoords = GetEntityCoords(PlayerPedId())
        local player = lib.getClosestPlayer(GetEntityCoords(PlayerPedId()), 5) 
        if not player then
            if #(Blips.Coords - playerCoords) < 5 then
                Draw3DText(Blips.Coords+vector(0.0,0.0,0.3), '~w~Mechanic Storage~n~Giu phim ~r~[E]~w~ de lay hang')
                if Storage.FailCount == -1 then
                    Client.StorageInteract()
                end
    
                DrawMarker(1, Blips.Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 1
            end
        end
        Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        local playerCoords = GetEntityCoords(PlayerPedId())
        if #(Blips.Coords - playerCoords) < 2 then
            local player = lib.getClosestPlayer(GetEntityCoords(PlayerPedId()), 5) 
            if not player then
                if IsControlPressed(0, 38) then
                    if Storage.FailCount < 1 then
                        Storage.Percent = Storage.Percent + Storage.InteractPoint
                        if Storage.Percent > 99 then Client.GetStorage() end
                    end
                else
                    if Storage.FailCount > 0 then
                        Storage.FailCount = Storage.FailCount - 0.1
                        Draw3DText(Blips.Coords+vector(0.0,0.0,0.05), '~w~[~r~Failed~w~]')
                    else
                        if Storage.FailCount == -1 and Storage.Percent > 10 then
                            Storage.FailCount = 20
                        else
                            Storage.Percent = 0
                            Storage.FailCount = -1
                        end
                    end
                end
                Sleep = 1
            end
        end
        Wait(Sleep)
    end
end)

function Client.GetStorage()
    local playerId = GetPlayerServerId(PlayerId())

    if lib.progressCircle({
        duration = 5000,
        position = 'bottom',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
        },
    }) then
        Storage.Percent = 0
        Storage.FailCount = -1

        local input = lib.inputDialog('Mechanic Storage', {
            {type = 'input', label = 'Pass Key', description = 'Hãy nhập Pass Key của đơn hàng bạn muốn lấy', required = true},
        })   
        if not input then return end
        local response = lib.callback.await('VehicleAlarm:server:GetStorageFromPassKey', source, input[1])

        if json.encode(response) == '[]' then
            return vlib:Notify(playerId, 6000, 'error', 'Pass Key không hợp lệ', 'Pass Key của bạn vừa nhập không trùng khớp với bất kỳ đơn hàng nào trong kho.')
        end

        local data = json.decode(response.data)
        response = lib.callback.await('VehicleAlarm:server:AddItemFromStorage', source, data)
    end
end
