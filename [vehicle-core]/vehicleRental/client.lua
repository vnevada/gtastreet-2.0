local json = require "json"
local vfunc = exports.core_function

-------------------------------------------------------------------------------------------------
------------------------------------------ UPDATE DATA ------------------------------------------
-------------------------------------------------------------------------------------------------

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

function Upper(str)
    return (str:gsub("^%l", string.upper))
end

function draw3dText(coords, text)
    SetTextColour(255,255,255,255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local vehicleRental = {}

RegisterNetEvent('VehicleRental:client:UpdateData', function(data)
    vehicleRental = data
end)

local RentalBlip = {}
Citizen.CreateThread(function()
    local response = lib.callback.await('VehicleRental:server:GetData')
    local count = 0
    for i, v in pairs(response) do
        count += 1
        local Coords = json.decode(v.spawn)
        Coords = vec3(Coords.x, Coords.y, Coords.z)
        
        local results = true
        for _, data in pairs(RentalBlip) do
            if #(data.Coords - Coords) < 100 then
                results = false
            end
        end
        if results then
            RentalBlip[count] = {Coords = Coords}
            RentalBlip[count].Blip = AddBlipForCoord(vec3(Coords.x, Coords.y, Coords.z))
            SetBlipSprite(RentalBlip[count].Blip, 225)
            SetBlipDisplay(RentalBlip[count].Blip, 4)
            SetBlipScale(RentalBlip[count].Blip, 0.7)
            SetBlipColour(RentalBlip[count].Blip, 56)
            SetBlipAsShortRange(RentalBlip[count].Blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString('Dia diem thue xe')
            EndTextCommandSetBlipName(RentalBlip[count].Blip)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            Sleep = 5000
            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)

            if json.encode(vehicleRental) == '[]' then
                local response = lib.callback.await('VehicleRental:server:GetData')
                vehicleRental = response
            else
                RentData = vehicleRental
                for i = 1, #RentData, 1 do
                    local rentalData = json.decode(RentData[i].rental)
                    local vehicle = ESX.Game.GetVehicles()
                    for d = 1, #vehicle do
                        local plate = GetVehicleNumberPlateText(vehicle[d])
                        if plate then
                            if string.match(plate, 'VR') then
                                local vehicleCoords = GetEntityCoords(vehicle[d])
                                local distance = #(playerCoords - vehicleCoords)
                                local id = string.gsub(plate, "VR", '')
                                if tonumber(id) == RentData[i].id then
                                    if distance < 10 then
                                        Sleep = 0
                                        SetVehicleDoorsLocked(vehicle[d], 1)
                                        draw3dText(vehicleCoords, ('Vehicle Rental ~b~#%s~w~~n~Gia thue: ~b~$%s~w~ - Stock: ~b~%s'):format(RentData[i].id, format_int(rentalData.price), format_int(rentalData.stock)))
                                        Entity(vehicle[d]).state:set('Engine', false, true)
                                    end
                                    local range = 10
                                    RemoveVehiclesFromGeneratorsInArea(vehicleCoords.x - range, vehicleCoords.y - range, vehicleCoords.z - range,
                                                                    vehicleCoords.x + range, vehicleCoords.y + range, vehicleCoords.z + range)
                                end
                            end
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

local playerMenuRental = true

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            local vehicles = ESX.Game.GetVehicles()
            if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
                if not playerMenuRental then
                    playerMenuRental = true
                end
            end
            if playerMenuRental then
                for i = 1, #vehicles, 1 do
                    if GetVehiclePedIsIn(PlayerPedId()) == vehicles[i] then
                        if string.match(GetVehicleNumberPlateText(vehicles[i]), 'VR') then
                            if IsPedInVehicle(PlayerPedId(), vehicles[i]) then
                                local vehicleProp = ESX.Game.GetVehicleProperties(vehicles[i]) 
                                RentData = vehicleRental
                                for i = 1, #RentData, 1 do
                                    if string.match(vehicleProp.plate, RentData[i].plate) then
                                        local vehicleData = json.decode(RentData[i].vehicle)
                                        local vehicleRent = json.decode(RentData[i].rental)
                                        if LocalPlayer.state.isRansack then
                                            exports.core_function:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~không thể thuê xe~w~ khi đang bị lục soát.')
                                            TaskLeaveVehicle(PlayerPedId(), vehicles[i], 16)
                                        else
                                            local alert = lib.alertDialog({
                                                header = 'Thông tin phương tiện đang cho thuê',
                                                content = ('Tên phương tiện: %s  \nGiá thuê: $%s/1 giờ'):format(Upper(vehicleData.model), format_int(vehicleRent.price)),
                                                size = 'xs',
                                                labels = {
                                                    cancel = 'Hủy bỏ',
                                                    confirm = 'Thuê'
                                                },
                                                centered = true,
                                                cancel = true
                                            })
                                            if alert == 'cancel' then
                                                playerMenuRental = false
                                            else
                                                local alert = lib.alertDialog({
                                                    header = 'Xác nhận thuê xe',
                                                    content = ('Bạn có chắc chắn muốn thuê phương tiện %s với giá $%s/1 giờ không?'):format(Upper(vehicleData.model), format_int(vehicleRent.price)),
                                                    size = 'lg',
                                                    labels = {
                                                        cancel = 'Không',
                                                        confirm = 'Có'
                                                    },
                                                    centered = true,
                                                    cancel = true
                                                })
                                                if alert == 'cancel' then
                                                    playerMenuRental = false
                                                else
                                                    local spawnCoords = json.decode(vehicleRental[i].spawn)
                                                    if spawnCoords.x == 0.0 then
                                                        playerMenuRental = false
                                                        vfunc:SendClientMessage(cache.serverId, 255, 255, 255,  "~r~Warning~w~: Phương tiện thuê này ~r~chưa được thiết lập~w~ vị trí Spawn.")
                                                    else
                                                        if vehicleRent.stock < 1 then
                                                            playerMenuRental = false
                                                            vfunc:SendClientMessage(cache.serverId, 255, 255, 255,  "~r~Warning~w~: Phương tiện thuê này ~r~đã hết stock~w~.")
                                                        else
                                                            SelectPayment(cache.serverId, vehicleRent.price, 'thuê xe', vehicleProp)
                                                            --CreateVehicleRental(cache.serverId, vehicleProp)
                                                            playerMenuRental = false
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

-------------------------------------------------------------------------------------------------
------------------------------------------- COMMANDS --------------------------------------------
-------------------------------------------------------------------------------------------------

RegisterCommand('rentconfig', function(source)
    playerId = cache.serverId
    if vfunc:GetPlayerAdmin() < 5 then return vfunc:noAccess(5) end
    RentalMenuSelect(playerId)
end)

-------------------------------------------------------------------------------------------------
------------------------------------------- FUNCTION --------------------------------------------
-------------------------------------------------------------------------------------------------

function RentalMenuSelect(playerId)
    local elements = {
        head = {'Lựa chọn có sẵn'},
        rows = {}
    }
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Tìm kiếm theo danh sách|search_list}} {{Tìm kiếm theo ID|search_id}} {{Tạo phương tiện|create_rental}}',
        }
    })
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'vehicleRental_menuSelect', elements, function(data, menu)
        if data.value == 'search_list' then
            ShowListRental(playerId)
        elseif data.value == 'search_id' then
            local input = lib.inputDialog('Nhập Vehicle Rental #ID', {
                {type = 'number', label = 'Vehicle Rental #', description = 'Vui lòng nhập ID của Vehicle Rental', icon = 'car'},
            })
            if not input then return end
            local vehicleID = input[1]
            ConfigVehicleRental(vehicleID)
        elseif data.value == 'create_rental' then
            local input = lib.inputDialog('Khởi tạo phương tiện cho thuê', {
                {type = 'input', label = 'Model', description = 'Nhập tên phương tiện', required = true, min = 1, max = 16},
                {type = 'number', label = 'Price', description = 'Nhập giá tiền cho thuê mỗi tiếng', required = true, icon = 'dollar'},
            })
            if not input then return end

            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)
            local playerHeading = GetEntityHeading(playerPed)
            local data = {
                model = input[1],
                price = input[2],
                posX = playerCoords.x,
                posY = playerCoords.y,
                posZ = playerCoords.z,
                heading = playerHeading,
            }
            ESX.Game.SpawnVehicle(data.model, playerCoords, playerHeading, function(vehicle) 
                local vehicleProp = ESX.Game.GetVehicleProperties(vehicle)
                ESX.TriggerServerCallback('vehicle_rental:server:CreateVehicle', function(cb)
                    ESX.TriggerServerCallback('vehicle_rental:server:GetVehicleFromPlate', function(cb)
                        ESX.Game.SetVehicleProperties(vehicle, {
                            plate = 'VR' .. cb.id
                        })
                        Entity(vehicle).state:set('fuel', 0, true)
                        SetVehicleDoorsLocked(vehicle, 1)
                        Entity(vehicle).state:set('PlayerVehicle', true, true)
                        TriggerServerEvent('vehicle_rental:server:UpdateRentalPlate', cb.id, 'VR'..cb.id)
                    end, vehicleProp)
                    ESX.UI.Menu.CloseAll()
                    -- ESX.Game.SetVehicleProperties(vehicle, {
                    --     plate = cb.plate
                    -- })
                end, data, vehicleProp)
            end)
            menu.close()
        end
    end, function(data, menu)
        menu.close()
    end)
end

function ShowListRental(playerId)
    local response = lib.callback.await('VehicleRental:server:GetData')
    RentData = response

    local elements = {
        head = {'#', 'Model', 'Price', 'Stock', ''},
        rows = {}
    }
    for i = 1, #RentData, 1 do
        local vehicleData = json.decode(RentData[i].vehicle)
        local rentalData = json.decode(RentData[i].rental)

        table.insert(elements.rows, {
            data = {id = RentData[i].id, plate = RentData[i].plate, x = vehicleData.posX, y = vehicleData.posY, z = vehicleData.posZ},
            cols = {
                RentData[i].id, Upper(vehicleData.model), '$'..format_int(rentalData.price), format_int(rentalData.stock), '{{Goto|goto_rental}} {{Get|get_rental}} {{Config|config_rental}} {{Spawn|spawn_rental}} {{Delete|remove_rental}}',
            }
        })
    end
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'vehicleRental_listRental', elements, function(data, menu)
        if data.value == 'config_rental' then
            local plate = data.data.plate
            local input = lib.inputDialog(('Điều chỉnh phương tiện thuê #%s'):format(data.data.id), {
                {type = 'number', label = 'Price', description = 'Nhập giá tiền cho thuê mỗi tiếng', icon = 'dollar'},
                {type = 'number', label = 'Stock', description = 'Cập nhật số lượng mới cho phương tiện thuê', icon = 'hashtag'},
            })
            if not input then return end

            local configData = {
                price = input[1],
                stock = input[2]
            }
            TriggerServerEvent('vehicle_rental:server:UpdateRental', plate, configData)
            TriggerServerEvent('vehicle_rental:server:LoadData')

            menu.close()
        elseif data.value == 'goto_rental' then
            local vehicleCoords = vector3(data.data.x, data.data.y, data.data.z)
            local playerPed = GetPlayerPed(PlayerId())
            SetEntityCoords(playerPed, vehicleCoords)
        elseif data.value == 'get_rental' then
            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)
            local playerHeading = GetEntityHeading(playerPed)

            local vehicles = ESX.Game.GetVehicles()
            for _, v in ipairs(vehicles) do
                if string.match(GetVehicleNumberPlateText(v), data.data.plate) then
                    vehicleId = tostring(vehicles)
                    SetEntityCoords(v, playerCoords)
                    SetEntityHeading(v, playerHeading)
                    TriggerServerEvent('vehicle_rental:server:UpdateRentalCoords', playerCoords, data.data.plate)
                    break
                end
            end
        elseif data.value == 'remove_rental' then
            local plate = data.data.plate
            TriggerServerEvent('vehicle_rental:server:RemoveRental', plate)
            menu.close()
        elseif data.value == 'spawn_rental' then
            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)
            local playerHeading = GetEntityHeading(playerPed)
            TriggerServerEvent('vehicle_rental:server:UpdateRentalSpawn', playerCoords, playerHeading, data.data.plate)
            menu.close()

        end
    end, function(data, menu)
        menu.close()
    end)
end

function ConfigVehicleRental(rentalId)
    local response = lib.callback.await('VehicleRental:server:GetData')
    RentData = response
    local elements = {
        head = {'#', 'Model', 'Price', 'Stock', ''},
        rows = {}
    }
    for i = 1, #RentData, 1 do
        local vehicleData = json.decode(RentData[i].vehicle)
        local rentalData = json.decode(RentData[i].rental)
        if rentalId == RentData[i].id then
            table.insert(elements.rows, {
                data = {id = RentData[i].id, plate = RentData[i].plate, x = vehicleData.posX, y = vehicleData.posY, z = vehicleData.posZ},
                cols = {
                    RentData[i].id, Upper(vehicleData.model), '$'..format_int(rentalData.price), format_int(rentalData.stock), '{{Goto|goto_rental}} {{Get|get_rental}} {{Config|config_rental}} {{Spawn|spawn_rental}} {{Delete|remove_rental}}',
                }
            })
        end
    end
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'vehicleRental_configRentalId', elements, function(data, menu)
        if data.value == 'config_rental' then
            local plate = data.data.plate
            local input = lib.inputDialog(('Điều chỉnh phương tiện thuê #%s'):format(data.data.id), {
                {type = 'number', label = 'Price', description = 'Nhập giá tiền cho thuê mỗi tiếng', icon = 'dollar'},
                {type = 'number', label = 'Stock', description = 'Cập nhật số lượng mới cho phương tiện thuê', icon = 'hashtag'},
            })
            if not input then return end

            local configData = {
                price = input[1],
                stock = input[2]
            }
            TriggerServerEvent('vehicle_rental:server:UpdateRental', plate, configData)
            TriggerServerEvent('vehicle_rental:server:LoadData')
            Wait(100)
            TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
            menu.close()
        elseif data.value == 'goto_rental' then
            local vehicleCoords = vector3(data.data.x, data.data.y, data.data.z)
            local playerPed = GetPlayerPed(PlayerId())
            SetEntityCoords(playerPed, vehicleCoords)
            TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
        elseif data.value == 'get_rental' then
            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)
            local playerHeading = GetEntityHeading(playerPed)

            local vehicles = ESX.Game.GetVehicles()
            for _, v in ipairs(vehicles) do
                if string.match(GetVehicleNumberPlateText(v), data.data.plate) then
                    vehicleId = tostring(vehicles)
                    SetEntityCoords(v, playerCoords)
                    SetEntityHeading(v, playerHeading)
                    TriggerServerEvent('vehicle_rental:server:UpdateRentalCoords', playerCoords, data.data.plate)
                    Wait(100)
                    TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
                    break
                end
            end
        elseif data.value == 'remove_rental' then
            local plate = data.data.plate
            TriggerServerEvent('vehicle_rental:server:RemoveRental', plate)
            Wait(100)
            TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
            menu.close()
        elseif data.value == 'spawn_rental' then
            local playerPed = GetPlayerPed(PlayerId())
            local playerCoords = GetEntityCoords(playerPed)
            local playerHeading = GetEntityHeading(playerPed)
            TriggerServerEvent('vehicle_rental:server:UpdateRentalSpawn', playerCoords, playerHeading, data.data.plate)
            Wait(100)
            TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
            menu.close()
        end
    end, function(data, menu)
        menu.close()
    end)
end

function CreateVehicleRental(playerId, prop, price)
    local plate = tostring(prop.plate)
    for i = 1, #vehicleRental, 1 do
        if vehicleRental[i].plate == plate then
            local spawnCoords = json.decode(vehicleRental[i].spawn)
            local vehicleData = json.decode(vehicleRental[i].vehicle)
            local rentalData = json.decode(vehicleRental[i].rental)
            local vehicleCoords = vector3(spawnCoords.x, spawnCoords.y, spawnCoords.z)
            local vehicleInfo = {
                name = vehicleData.model,
                coords = vehicleCoords,
                heading = spawnCoords.heading
            }
            TriggerServerEvent('vehicle_rental:server:CreatePlayerVehicle', vehicleInfo, playerId, price)
            vfunc:SendClientMessage(playerId, 255, 255, 255,  ("~y~Vehicle Rental~w~: Bạn đã thuê phương tiện ~y~%s~w~ với giá là ~y~$%s~w~/1 giờ."):format(Upper(vehicleData.model), format_int(rentalData.price)))
            TriggerServerEvent('vehicle_rental:server:UpdateRentalStock', prop.plate)

            -- if LocalPlayer.state.Tutorial == 1 then
            --     LocalPlayer.state:set('Tutorial', 2, true)
            --     exports.player_tutorial:StartTutorial()
            -- end
            Wait(100)
            TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
            break
        end
    end
end

RegisterNetEvent('vehicle_rental:client:SendMessageRental', function(msg, plate)
    vfunc:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255,  ("~s~Thời gian phương tiện sẽ hết hạn vào lúc ~y~%s~s~."):format(msg))
    vfunc:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255,  "~s~Sử dụng ~y~/v list~s~ để lấy/cất phương tiện.")
    TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), plate)

    if GetResourceState('vTutorial'):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask('kd1') then
        exports.vTutorial:SetPlayerTask('kd1', true)
        TriggerEvent('vTutorial:client:StartTutorial')
    end
end)

function SelectPayment(playerId, price, reason, prop)
    local elements = {
        head = {'Lựa chọn phương thức thanh toán'},
        rows = {}
    }
    
    table.insert(elements.rows, {
        data = {},
        cols = {
            ('Số tiền cần thanh toán là $%s cho việc %s'):format(format_int(price), reason),
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Thanh toán tiền mặt|payment_pocket}} {{Thanh toán bằng thẻ|payment_bank}}',
        }
    })
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'selectPayment_function', elements, function(data, menu)
        if data.value == 'payment_pocket' then
            local count = exports.ox_inventory:Search('count', 'money')
            if tonumber(count) < tonumber(price) then
                return vfunc:SendClientMessage(playerId, 255, 255, 255,  "~r~Warning~w~: Bạn ~r~không có đủ~w~ tiền mặt để thanh toán.")
            else
                TriggerServerEvent('vehicle_rental:server:PaymentPocket', playerId, price)
                CreateVehicleRental(playerId, prop, price)
                Wait(100)
                TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
                menu.close()
            end
        elseif data.value == 'payment_bank' then
            for i=1, #ESX.GetPlayerData().accounts, 1 do
                if ESX.GetPlayerData().accounts[i].name == 'bank' then
                    local bankAccount = ESX.GetPlayerData().accounts[i].money
                    if tonumber(bankAccount) < tonumber(price) then
                        return vfunc:SendClientMessage(playerId, 255, 255, 255,  "~r~Warning~w~: Bạn ~r~không có đủ~w~ tiền trong ngân hàng để thanh toán.")
                    else
                        TriggerServerEvent('vehicle_rental:server:PaymentBank', playerId, price)
                        CreateVehicleRental(playerId, prop, price)
                        Wait(100)
                        TriggerServerEvent("VehicleRental:server:UpdateDataToAll")
                        menu.close()
                    end
                end
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end