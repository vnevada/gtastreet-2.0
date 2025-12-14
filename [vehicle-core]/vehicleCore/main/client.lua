local vfunc = exports.core_function

local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function StringTrim(value)
    value = value or ""
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end


-- -- /createvehicle [playerid] [vehicleName] [colour] [secondsColour]
-- RegisterCommand('createvehicle', function(source, args)
--      if vfunc:GetPlayerAdmin() < 5 then return vfunc:noAccess(5) end

--      local playerId       = args[1]
--      local vehicleName    = args[2]
--      local primaryColour = args[3]
--      local secondColour  = args[4]

--      local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
--      local playerCoords = GetEntityCoords(playerPed)
--      local playerHeading = GetEntityHeading(playerPed)

--      ESX.Game.SpawnVehicle(vehicleName, playerCoords, playerHeading, function(vehicle) 
--          ESX.Game.SetVehicleProperties(vehicle, {
--              color1 = tonumber(primaryColour),
--              color2 = tonumber(secondColour)
--          })
--          local vehicleProp = ESX.Game.GetVehicleProperties(vehicle)
--          local vehicleInfo = {
--              playerId = playerId,
--              name = vehicleName,
--              plate = vehicleProp.plate,
--              color1 = primaryColour,
--              color2 = secondColour,
--              coords = playerCoords,
--              heading = playerHeading
--          }
--          Entity(vehicle).state:set('fuel', 100, true)

--          ESX.TriggerServerCallback('vehiclePersonal:server:CreatePlayerVehicle', function(callback)
--              if callback.results then
--              end
--          end, vehicleInfo)
--      end)
-- end)

-- RegisterCommand('changeplate', function(source, args)
--      local plate = tostring(args[1])
--      local vehicle = GetVehiclePedIsIn(PlayerPedId())

--      SetVehicleNumberPlateText(vehicle, plate)
-- end)

local Panel = {}
local vehicleBlip = 0
local findVehicle = false
local findVehicleCoords = -1
local findVehicleName = ''


-- /v [option]
-- Option: list, find, sell
RegisterCommand('v', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local option = tostring(args[1]):lower()
    if string.len(option) < 4 then 
        vfunc:ArgsNull('/v [lựa chọn]', 'Dùng để thực hiện các thao tác cho Vehicle.') 
        return vfunc:SendClientMessage(playerId, 255, 255, 255, '~s~Các lựa chọn: list, flist, engine, status lock, leave, fuel.')
    end

    if option == 'list' then
        Panel:VehicleMenu('personal')
    elseif option == 'status' then
        local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
        if vehicleId > 0 then
            local vehicleProp = ESX.Game.GetVehicleProperties(vehicleId)
            vfunc:SendClientMessage(playerId, 255, 255, 255, ('~y~[Vehicle Status]~s~ Engine Health: %s | Body Health: %s | Tank Health: %s'):format(vehicleProp.engineHealth, vehicleProp.bodyHealth, vehicleProp.tankHealth))
        else
            vfunc:Notify(playerId, 6000, 'error', 'Không ngồi trên phương tiện', 'Nhân vật bạn cần phải ngồi trên phương tiện để thực hiện lệnh này.')
        end
    elseif option == 'fuel' then
        local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
        if vehicleId > 0 then
            local fuel = vCore.Vehicle.GetFuel(vehicleId)
            vfunc:SendClientMessage(playerId, 255, 255, 255, ('~y~[Vehicle Fuel]~s~ %s'):format(fuel))
        else
            vfunc:Notify(playerId, 6000, 'error', 'Không ngồi trên phương tiện', 'Nhân vật bạn cần phải ngồi trên phương tiện để thực hiện lệnh này.')
        end
    elseif option == 'engine' then
        TriggerEvent('VehicleControl:client:Engine')
    elseif option == 'leave' then
        if GetVehiclePedIsIn(PlayerPedId(), false) ~= 0 then
            TaskLeaveVehicle(PlayerPedId(), GetVehiclePedIsIn(PlayerPedId(), false), 0)
        end
    elseif option == 'lock' then
        TriggerEvent('VehicleControl:client:Locked')
    elseif option == 'flist' then
        Citizen.CreateThread(function() -- Added thread for async callback
            if LocalPlayer.state.factionTag then
                local cb = lib.callback.await('VehicleFaction:server:GetFactionData', false, LocalPlayer.state.factionTag)
                if cb then
                    for i, v in pairs(cb) do
                        local garage = json.decode(v.garage)
                        for g = 1, #garage do
                            local coords = GetEntityCoords(PlayerPedId())
                            local garageCoords = vector3(garage[g].coords.x, garage[g].coords.y, garage[g].coords.z)
                            local distance = #(coords - garageCoords)
                            if distance < 3 then
                                TriggerEvent('VehicleFaction:client:ShowVehicleMenu', 1, 0)
                            end
                        end
                    end
                end
            end
        end)
    end
end)

function Panel:VehicleMenu(type)
    local playerId = GetPlayerServerId(PlayerId())
    
    Citizen.CreateThread(function() -- Flattened callback
        local callback = lib.callback.await('vehiclePersonal:server:GetPlayerVehicles', false, playerId)
        
        if callback then
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                reset = true,
            })

            if #callback == 0 then
                SendNUIMessage({
                    display = true,
                    type = type,
                    nomore = true,
                })
            else
                local limit = 100
                if LocalPlayer.state.Donator == 'Diamond' then limit += 5 end
                if LocalPlayer.state.Donator == 'Platinum' then limit += 4 end
                if LocalPlayer.state.Donator == 'Gold' then limit += 2 end

                local count = false
                for i, v in ipairs(callback) do
                    if v.type == type and (not v.impound or v.impound == 'null' or v.impound == '[]' or v.impound == '{}') then
                        count = true
                        local rental = json.decode(v.rental)
                        local vHealth = json.decode(v.health)
                        local health = lib.callback.await('VehicleCore:callback:GetVehicleHealth', false, v.plate) -- Changed source to false (client side await)
                        
                        local GarageName = v.garage
                        local Select = false
                        if not string.match(v.garage, 'House Garage') then
                            GarageName, Select = exports.vehicleGarage:GetGarageName(v.garage or 'BetsyoneilMall')
                        end

                        if rental ~= nil then
                            SendNUIMessage({
                                results = true,
                                display = true,
                                type = type,
                                id = v.id,
                                status = v.status,
                                model = v.name,
                                garage = GarageName,
                                plate = v.plate,
                                rental = rental.status,
                                time = rental.time,
                                price = rental.renew,
                                select = Select
                            })
                        else
                            if i <= limit then
                                SendNUIMessage({
                                    results = true,
                                    display = true,
                                    type = type,
                                    id = v.id,
                                    status = v.status,
                                    model = v.name,
                                    plate = v.plate,
                                    garage = GarageName,
                                    health = health or math.floor(vHealth.engine),
                                    limit = limit,
                                    select = Select
                                })
                            end
                        end
                    end
                end
                if not count then
                    SendNUIMessage({
                        display = true,
                        type = type,
                        nomore = true,
                    })
                end
            end
        end
    end)
end

RegisterNUICallback('SelectVehicleMenu', function(data, cb)
    SendNUIMessage({
        clear = true,
    })
    Panel:VehicleMenu(data.type)
end)

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

RegisterNUICallback('Clicked', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())
    local vehiclePlate = data.plate
    local vehicleName = data.model

    if data.status == '0' then
        SpawnVehicle(vehiclePlate, vehicleName, true)
    elseif data.status == '1' then
        RemoveBlip(vehicleBlip)
        RemoveVehicle(vehiclePlate, vehicleName)
    elseif data.status == 'find' then
        Citizen.CreateThread(function() -- Added thread
            local callback = lib.callback.await('vehiclePersonal:server:GetPlayerVehicle', false, vehiclePlate)
            if callback then
                if vehicleBlip then
                    RemoveBlip(vehicleBlip)
                    Wait(1000)
                end
                
                findVehicle = true
                findVehicleName = vehicleName

                local vehicle = ESX.Game.GetVehicles()
                for i = 1, #vehicle do
                    if StringTrim(GetVehicleNumberPlateText(vehicle[i])) == StringTrim(vehiclePlate) then
                        findVehicleCoords = GetEntityCoords(vehicle[i])
                    end
                end
                if findVehicleCoords == -1 then
                    if callback.plate == vehiclePlate then
                        findVehicleCoords = json.decode(callback.coords)
                        findVehicleCoords = vector3(findVehicleCoords.posX, findVehicleCoords.posY, findVehicleCoords.posZ)
                    end
                end

            
                local coords = json.decode(callback.coords)
                local zoneName = zones[GetNameOfZone(coords.posX, coords.posY, coords.posZ)]
                local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.posX, coords.posY, coords.posZ))

                vfunc:SendClientMessage(playerId, 255, 255, 255, ('~y~Vehicle Personal~w~: Phương tiện ~y~%s~w~ đang ở ~y~%s~w~, ~y~%s~w~.'):format(stringUpper(vehicleName), streetName, zoneName))
                vfunc:SendClientMessage(playerId, 255, 255, 255, '~s~Hệ thống ~r~đã đánh dấu~s~ vị trí phương tiện của bạn trên bản đồ.')
                findVehicle = true
            end
        end)
    elseif data.status == 'renew' then
        SelectPayment(playerId, tonumber(data.price), vehiclePlate, 'gia hạn thuê xe')
    elseif data.status == 'cre-keys' then
        local price = 50
        local alert = lib.alertDialog({
            header = 'Cre-Keys?',
            content = ('Bạn có muốn cre thêm chìa khóa cho phương tiện %s không?\n\nChi phí: $%s/1 lần.'):format(vehiclePlate, price),
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Có',
                cancel  = 'Hủy bỏ'
            }
        })
          
        if alert == 'confirm' then
            if exports.ox_inventory:GetItemCount('money') < price then
                return exports.core_function:Notify(playerId, 10000, 'error', 'Không có đủ tiền', ('Bạn không có đủ $%s để tiền hành tạo chìa khóa.'):format(price))
            end
            TriggerNetEvent('VehicleCore:server:GivePlayerKeys', vehiclePlate, price)
            exports.core_function:Notify(playerId, 10000, 'success', 'Hoàn tất Cre-Keys', ('Bạn đã nhận được 1 chìa khóa %s.'):format(vehiclePlate))
        end
    end

    SendNUIMessage({
        display = false,
        clear = true,
    })
    SetNuiFocus(false, false)

end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

-------------------------------------------------------------------------------------------------
------------------------------------------- FUNCTIONS -------------------------------------------
-------------------------------------------------------------------------------------------------

local vehiclePersonal = {}

RegisterNetEvent('vehiclePersonal:client:UpdateDataToAll', function(data)
    vehiclePersonal = data
    -- print(DumpTable(data))
end)

function GetVehiclePersonalData()
    return vehiclePersonal
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            local vehicle = ESX.Game.GetVehicles()
            for d = 1, #vehiclePersonal do
                for i = 1, #vehicle do
                    if vehiclePersonal[d].status == 1 and vehiclePersonal[d].type == 'rental' then
                        if StringTrim(GetVehicleNumberPlateText(vehicle[i])) == StringTrim(vehiclePersonal[d].plate) then
                            local rental = json.decode(vehiclePersonal[d].rental)
                            if rental.status == 0 then
                                if IsPedInVehicle(PlayerPedId(), vehicle[i], true) then
                                    local playerId = GetPlayerServerId(PlayerId())
                                    exports.core_function:Notify(playerId, 10000, 'error', 'Phương tiện đã hết hạn', 'Nếu bạn là chủ phương tiện hãy /v list để gia hạn.')
                                    TaskLeaveVehicle(PlayerPedId(), vehicle[i], 1)
                                    Sleep = 0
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

function stringUpper(string)
    return string:gsub('^%l', string.upper)
end

RegisterNetEvent('VehiclePersonal:client:SpawnVehicle', function(plate)
    for i = 1, #vehiclePersonal do
        if vehiclePersonal[i].plate == plate then
            SpawnVehicle(plate, vehiclePersonal[i].name, false)
            Wait(100)
        end
    end
end)

local BusinessGarage = {
    'benny',
    'tuner'
}

function SpawnVehicle(vehiclePlate, vehicleName, boolen, nCoords)
    local playerId = GetPlayerServerId(PlayerId())
    
    Citizen.CreateThread(function() -- Flattened Logic
        local cb = lib.callback.await('VehicleCore:server:CheckVehicleAvaliable', false, vehiclePlate)

        if cb.done then
            return vfunc:Notify(playerId, 6000, 'error', 'Không thể Spawn phương tiện', ('Phương tiện %s đang được sử dụng.'):format(vehicleName))
        else
            local callback = lib.callback.await('vehiclePersonal:server:GetPlayerVehicle', false, vehiclePlate)
            local vehicle = callback
            local vehicleCoords = json.decode(vehicle.coords)
            local coords = nCoords or vector4(vehicleCoords.posX, vehicleCoords.posY, vehicleCoords.posZ, vehicleCoords.heading)
            
            if callback then
                if boolen then
                    for k, v in pairs(BusinessGarage) do
                        if vehicle.garage == v then
                            if not LocalPlayer.state.Business or LocalPlayer.state.Business.tag ~= v then
                                return vfunc:Notify(playerId, 6000, 'error', ('Phương tiện bạn đang ở trong Garage của %s.'):format(FirstToUpper(vehicle.garage)))
                            end
                        end
                    end

                    if #(GetEntityCoords(PlayerPedId()) - vec3(coords.x, coords.y, coords.z)) > 50 then
                        return vfunc:SendErrorMessage(playerId, 'Bạn ~r~không ở gần vị trí~w~ phương tiện bạn đang đậu.')
                    end

                    local veh = lib.getClosestVehicle(vec3(coords.x, coords.y, coords.z), 3)
                    local recoords = false
                    if veh then
                        vfunc:SendErrorMessage(playerId, 'Nơi này ~r~đang có phương tiện đậu~w~, bạn không thể spawn phương tiện này ra.')
                        vfunc:SendErrorMessage(playerId, '~y~Hãy di chuyển ra vị trí khác trong 5 giây, hệ thống sẽ Spawn phương tiện ở gần bạn.')
                        recoords = true
                        Wait(6000)
                    end
    
                    if recoords then
                        veh = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 3)
                        if veh then
                            return vfunc:SendErrorMessage(playerId, 'Nơi này ~r~đang có phương tiện đậu~w~, bạn không thể spawn phương tiện này ra.')
                        else
                            coords = GetEntityCoords(PlayerPedId())
                            coords = { x = coords.x, y = coords.y, z = coords.z, w = GetEntityHeading(PlayerPedId())}
                        end
                    end
                end


                ESX.Game.SpawnVehicle(vehicle.name, coords, coords.w, function(vehResults)

                    vehicleHealth = json.decode(vehicle.health)
                    if vehicleHealth.tank < 0 then vehicleHealth.tank = 1000.0 end
                    if vehicleHealth.engine < 0 then vehicleHealth.engine = -4000.0 end
                    if vehicleHealth.body < 500.0 then
                        SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                        SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                        SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                        SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                    end
                    
                    ------------------ PREPARE ------------------
                    SetVehicleModKit(vehResults, 0)
                    Wait(200) -- wait vehicle setup to finish

                    vehicleColour = json.decode(vehicle.colour)
                    vehicleColour2 = json.decode(vehicle.colour2)

                    -- SetVehicleCustomPrimaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                    -- SetVehicleCustomSecondaryColour(vehResults, tonumber(vehicleColour2.r), tonumber(vehicleColour2.g), tonumber(vehicleColour2.b))
                    
                    ESX.Game.SetVehicleProperties(vehResults, {
                        plate = vehicle.fakeplate or vehicle.plate,
                        engineHealth = vehicleHealth.engine,
                        bodyHealth = vehicleHealth.body,
                        tankHealth = vehicleHealth.tank
                    })

                    ----------------------------- VEHICLE TIRES -----------------------------
                    vehicleData_Tires = json.decode(vehicle.tires)
                    for i, v in ipairs(vehicleData_Tires) do if v.status == 1 then
                            SetVehicleTyreBurst(vehResults, v.id, 0, 100.0)
                    end end
                    ----------------------------- VEHICLE BODY -----------------------------
                    vehicleData_Body = json.decode(vehicle.body)
                    for i, v in ipairs(vehicleData_Body) do if v.status == 1 then
                            SetVehicleDoorBroken(vehResults, v.id, false)
                    end end
                    ----------------------------- VEHICLE WINDOWS -----------------------------
                    vehicleData_Windows = json.decode(vehicle.windows)
                    for i, v in ipairs(vehicleData_Windows) do 
                        if v.status == 0 then SmashVehicleWindow(vehResults, v.id) end
                    end
                    
                    Entity(vehResults).state:set('PlayerVehicle', true, true)
                    Entity(vehResults).state:set('fuel', vehicle.fuel, true)

                    if GetVehicleClass(vehResults) ~= 13 and GetVehicleClass(vehResults) ~= 8 then
                        SetVehicleDoorsLocked(vehResults, 2)
                        Entity(vehResults).state:set('Locked', true, true)
                    else
                        SetVehicleDoorsLocked(vehResults, 1)
                        Entity(vehResults).state:set('Locked', false, true)
                    end

                    local vMod = json.decode(vehicle.mods)
                    vCore.Util.dumpTable(vMod)
                    if vMod and type(vMod) == "table" and next(vMod) then

                        ------------------ COLORS ------------------
                        if vMod.color1 or vMod.color2 then
                            local primaryIndex, secondaryIndex = 0, 0

                            -- Primary color
                            if vMod.color1 then
                                if type(vMod.color1) == "table" then
                                    SetVehicleCustomPrimaryColour(vehResults, vMod.color1[1], vMod.color1[2], vMod.color1[3])
                                elseif type(vMod.color1) == "number" then
                                    primaryIndex = vMod.color1
                                end
                            end

                            -- Secondary color
                            if vMod.color2 then
                                if type(vMod.color2) == "table" then
                                    SetVehicleCustomSecondaryColour(vehResults, vMod.color2[1], vMod.color2[2], vMod.color2[3])
                                elseif type(vMod.color2) == "number" then
                                    secondaryIndex = vMod.color2
                                end
                            end

                            -- Apply indexed colors only if one or both are numbers
                            if type(vMod.color1) == "number" or type(vMod.color2) == "number" then
                                SetVehicleColours(vehResults, primaryIndex, secondaryIndex)
                            end
                        end


                        if vMod.pearlescentColor and vMod.wheelColor then
                            SetVehicleExtraColours(vehResults, vMod.pearlescentColor, vMod.wheelColor)
                        end

                        if vMod.dashboardColor then
                            SetVehicleDashboardColour(vehResults, vMod.dashboardColor)
                        end

                        if vMod.interiorColor then
                            SetVehicleInteriorColour(vehResults, vMod.interiorColor)
                        end

    
                        ------------------ PLATES ------------------
                        if vMod.plateIndex then
                            SetVehicleNumberPlateTextIndex(vehResults, vMod.plateIndex)
                        end

    
                        ------------------ MODS ------------------
                        -- Performance / exterior
                        if vMod.modSpoilers      and vMod.modSpoilers     ~= -1 then SetVehicleMod(vehResults, 0,  vMod.modSpoilers) end -- VMT_SPOILER
                        if vMod.modFrontBumper   and vMod.modFrontBumper  ~= -1 then SetVehicleMod(vehResults, 1,  vMod.modFrontBumper) end -- VMT_BUMPER_F
                        if vMod.modRearBumper    and vMod.modRearBumper   ~= -1 then SetVehicleMod(vehResults, 2,  vMod.modRearBumper) end -- VMT_BUMPER_R
                        if vMod.modSideSkirt     and vMod.modSideSkirt    ~= -1 then SetVehicleMod(vehResults, 3,  vMod.modSideSkirt) end -- VMT_SKIRT
                        if vMod.modExhaust       and vMod.modExhaust      ~= -1 then SetVehicleMod(vehResults, 4,  vMod.modExhaust) end -- VMT_EXHAUST
                        if vMod.modFrame         and vMod.modFrame        ~= -1 then SetVehicleMod(vehResults, 5,  vMod.modFrame) end -- VMT_CHASSIS
                        if vMod.modGrille        and vMod.modGrille       ~= -1 then SetVehicleMod(vehResults, 6,  vMod.modGrille) end -- VMT_GRILL
                        if vMod.modHood          and vMod.modHood         ~= -1 then SetVehicleMod(vehResults, 7,  vMod.modHood) end -- VMT_BONNET
                        if vMod.modFender        and vMod.modFender       ~= -1 then SetVehicleMod(vehResults, 8,  vMod.modFender) end -- VMT_WING_L
                        if vMod.modRightFender   and vMod.modRightFender  ~= -1 then SetVehicleMod(vehResults, 9,  vMod.modRightFender) end -- VMT_WING_R
                        if vMod.modRoof          and vMod.modRoof         ~= -1 then SetVehicleMod(vehResults, 10, vMod.modRoof) end -- VMT_ROOF

                        -- Performance
                        if vMod.modEngine        and vMod.modEngine       ~= -1 then SetVehicleMod(vehResults, 11, vMod.modEngine) end -- VMT_ENGINE
                        if vMod.modBrakes        and vMod.modBrakes       ~= -1 then SetVehicleMod(vehResults, 12, vMod.modBrakes) end -- VMT_BRAKES
                        if vMod.modTransmission  and vMod.modTransmission ~= -1 then SetVehicleMod(vehResults, 13, vMod.modTransmission) end -- VMT_GEARBOX
                        if vMod.modHorns         and vMod.modHorns        ~= -1 then SetVehicleMod(vehResults, 14, vMod.modHorns) end -- VMT_HORN
                        if vMod.modSuspension    and vMod.modSuspension   ~= -1 then SetVehicleMod(vehResults, 15, vMod.modSuspension) end -- VMT_SUSPENSION
                        if vMod.modArmor         and vMod.modArmor        ~= -1 then SetVehicleMod(vehResults, 16, vMod.modArmor) end -- VMT_ARMOUR

                        -- Turbo
                        if vMod.modTurbo ~= nil then
                            ToggleVehicleMod(vehResults, 18, vMod.modTurbo) -- VMT_TURBO
                        end
                        
                        -- WINDOW TINT 
                        if vMod.windowTint and vMod.windowTint ~= -1 then
                            SetVehicleWindowTint(vehicleId, vMod.windowTint)
                        end
                        
                        -- Xenon
                        if vMod.modXenon ~= nil and vMod.modXenon then
                            ToggleVehicleMod(vehResults, 22, true)
                        else
                            if vMod.xenonColor ~= nil then
                                ToggleVehicleMod(vehResults, 22, true)
                            end
                        end

                        if vMod.xenonColor ~= nil then
                            local color = tonumber(vMod.xenonColor)
                            if color >= 0 and color <= 255 then
                                SetVehicleXenonLightsColor(vehResults, color)
                            else
                                SetVehicleXenonLightsColor(vehResults, -1)
                            end
                        end

                        -- Neon
                        if vMod.neonEnabled then
                            for i = 0, 3 do
                                SetVehicleNeonLightEnabled(vehResults, i, vMod.neonEnabled[i+1] or false)
                            end
                        end
                        if vMod.neonColor then
                            SetVehicleNeonLightsColour(vehResults, vMod.neonColor[1], vMod.neonColor[2], vMod.neonColor[3])
                        end

                        -- Smoke
                        if vMod.modSmokeEnabled ~= nil then
                            ToggleVehicleMod(vehResults, 20, vMod.modSmokeEnabled == true or vMod.modSmokeEnabled == 1)
                            if vMod.tyreSmokeColor then
                                SetVehicleTyreSmokeColor(vehResults, vMod.tyreSmokeColor[1], vMod.tyreSmokeColor[2], vMod.tyreSmokeColor[3])
                            end
                        end

                        -- Wheels
                        if vMod.wheels ~= nil then
                            SetVehicleWheelType(vehResults, tonumber(vMod.wheels) or 0)

                            if vMod.modFrontWheels and tonumber(vMod.modFrontWheels) ~= -1 then  -- VMT_WHEELS
                                SetVehicleMod(vehResults, 23,tonumber(vMod.modFrontWheels) or -1, vMod.modCustomFrontWheels == true)
                                -- SetVehicleExtraColours(vehResults, wheels.pearlescent, wheels.color)
                            end

                            if vMod.modBackWheels and tonumber(vMod.modBackWheels) ~= -1 then  -- VMT_WHEELS_REAR_OR_HYDRAULICS
                                SetVehicleMod(vehResults, 24,tonumber(vMod.modBackWheels) or -1, vMod.modCustomBackWheels == true)
                                -- SetVehicleExtraColours(vehResults, wheels.pearlescent, wheels.color)
                            end
                        end

                        -- Other cosmetic mods
                        if vMod.modPlateHolder   and vMod.modPlateHolder   ~= -1 then SetVehicleMod(vehResults, 25, vMod.modPlateHolder) end -- VMT_PLTHOLDER
                        if vMod.modVanityPlate   and vMod.modVanityPlate   ~= -1 then SetVehicleMod(vehResults, 26, vMod.modVanityPlate) end -- VMT_PLTVANITY
                        if vMod.modTrimA         and vMod.modTrimA         ~= -1 then SetVehicleMod(vehResults, 27, vMod.modTrimA) end -- VMT_INTERIOR1
                        if vMod.modOrnaments     and vMod.modOrnaments     ~= -1 then SetVehicleMod(vehResults, 28, vMod.modOrnaments) end -- VMT_INTERIOR2
                        if vMod.modDashboard     and vMod.modDashboard     ~= -1 then SetVehicleMod(vehResults, 29, vMod.modDashboard) end -- VMT_INTERIOR3
                        if vMod.modDial          and vMod.modDial          ~= -1 then SetVehicleMod(vehResults, 30, vMod.modDial) end -- VMT_INTERIOR4
                        if vMod.modDoorSpeaker   and vMod.modDoorSpeaker   ~= -1 then SetVehicleMod(vehResults, 31, vMod.modDoorSpeaker) end -- VMT_INTERIOR5
                        if vMod.modSeats         and vMod.modSeats         ~= -1 then SetVehicleMod(vehResults, 32, vMod.modSeats) end -- VMT_SEATS
                        if vMod.modSteeringWheel and vMod.modSteeringWheel ~= -1 then SetVehicleMod(vehResults, 33, vMod.modSteeringWheel) end -- VMT_STEERING
                        if vMod.modShifterLeavers and vMod.modShifterLeavers ~= -1 then SetVehicleMod(vehResults, 34, vMod.modShifterLeavers) end -- VMT_KNOB
                        if vMod.modAPlate        and vMod.modAPlate        ~= -1 then SetVehicleMod(vehResults, 35, vMod.modAPlate) end -- VMT_PLAQUE
                        if vMod.modSpeakers      and vMod.modSpeakers      ~= -1 then SetVehicleMod(vehResults, 36, vMod.modSpeakers) end -- VMT_ICE
                        if vMod.modTrunk         and vMod.modTrunk         ~= -1 then SetVehicleMod(vehResults, 37, vMod.modTrunk) end -- VMT_TRUNK
                        if vMod.modHydrolic      and vMod.modHydrolic      ~= -1 then SetVehicleMod(vehResults, 38, vMod.modHydrolic) end -- VMT_HYDRO
                        if vMod.modEngineBlock   and vMod.modEngineBlock   ~= -1 then SetVehicleMod(vehResults, 39, vMod.modEngineBlock) end -- VMT_ENGINEBAY1
                        if vMod.modAirFilter     and vMod.modAirFilter     ~= -1 then SetVehicleMod(vehResults, 40, vMod.modAirFilter) end -- VMT_ENGINEBAY2
                        if vMod.modStruts        and vMod.modStruts        ~= -1 then SetVehicleMod(vehResults, 41, vMod.modStruts) end -- VMT_ENGINEBAY3
                        if vMod.modArchCover     and vMod.modArchCover     ~= -1 then SetVehicleMod(vehResults, 42, vMod.modArchCover) end -- VMT_CHASSIS2
                        if vMod.modAerials       and vMod.modAerials       ~= -1 then SetVehicleMod(vehResults, 43, vMod.modAerials) end -- VMT_CHASSIS3
                        if vMod.modTrimB         and vMod.modTrimB         ~= -1 then SetVehicleMod(vehResults, 44, vMod.modTrimB) end -- VMT_CHASSIS4
                        if vMod.modTank          and vMod.modTank          ~= -1 then SetVehicleMod(vehResults, 45, vMod.modTank) end -- VMT_CHASSIS5
                        if vMod.modWindows       and vMod.modWindows       ~= -1 then SetVehicleMod(vehResults, 46, vMod.modWindows) end -- VMT_DOOR_L
                        if vMod.modDoorsR        and vMod.modDoorsR        ~= -1 then SetVehicleMod(vehResults, 47, vMod.modDoorsR) end -- VMT_DOOR_R
                        if vMod.modLivery        and vMod.modLivery        ~= -1 then SetVehicleMod(vehResults, 48, vMod.modLivery) end -- VMT_LIVERY_MOD
                        if vMod.modRoofLivery    and vMod.modRoofLivery    ~= -1 then SetVehicleRoofLivery(vehResults, vMod.modRoofLivery) end
                        if vMod.modLightbar      and vMod.modLightbar      ~= -1 then SetVehicleMod(vehResults, 49, vMod.modLightbar) end -- VMT_LIGHTBAR


                        ------------------ EXTRA MODS ------------------
                        if vMod.extras then
                            for id, enabled in pairs(vMod.extras) do
                                if enabled == 1 or enabled == true then
                                    SetVehicleExtra(vehicleId, tonumber(id), 0) -- 0 = turn on
                                else
                                    SetVehicleExtra(vehicleId, tonumber(id), 1) -- 1 = turn off
                                end
                            end
                        end
                        -- Handle tyres can burst toggle
                        if vMod.tyresCanBurst ~= nil then
                            SetVehicleTyresCanBurst(vehicleId, vMod.tyresCanBurst == 1 or vMod.tyresCanBurst == true)
                        end
                    end

                    local insurance = json.decode(vehicle.insurance)
                    local alarm, lock = nil, nil
                    if insurance.alarm then
                        if insurance.alarm > 0 then
                            alarm = insurance.alarm
                        end
                    end
                    if insurance.lock then
                        if insurance.lock > 0 then
                            lock = insurance.lock
                        end
                    end

                    local success = exports.vehicleDirt:SetDirtLevel(vehResults, vehicle.dirty_level)

                    if success then
                        print("Dirt level updated!")
                    end
                    
                    -- Await inside the spawn function because it was part of the flow
                    Citizen.CreateThread(function()
                        local callback = lib.callback.await('vehiclePersonal:server:UpdateStatusSpawn', false, VehToNet(vehResults), alarm, lock, vehiclePlate)
                        
                        local windows = json.decode(callback.windows)
                        if boolen then
                            vfunc:SendClientMessage(playerId, 255, 255, 255, ('~y~Vehicle Personal~w~: Bạn đã lấy phương tiện ~y~%s~w~ ra khỏi Garage.'):format(stringUpper(vehicleName)))

                            local LogData = {
                                color = 'green',
                                title = ('%s - Spawn Vehicle'):format(vehiclePlate),
                                content = ('Đã được Spawn ra bởi %s.\n\n\
                                            Health hiện tại:\n\
                                            Body: %s\n\
                                            Engine: %s\n\
                                            Tank: %s'):format(LocalPlayer.state.playerName, vehicleHealth.engine, vehicleHealth.body, vehicleHealth.tank)
                            }
                            TriggerServerEvent('AdminLog:server:AddLog', 'vehicles', LogData.color, LogData.title, LogData.content)
                        end
                        Wait(500)
                        for i, v in ipairs(windows) do 
                            if v.status == 1 then FixVehicleWindow(vehResults, v.id) end
                        end

                        if vehicle.fakeplate then
                            TriggerServerEvent('VehicleCore:server:SetEntityFakePlate', VehToNet(vehResults), vehicle.plate, vehicle.fakeplate)
                        end
                    end)
                end, vehiclePlate) -- ESX.Game.SpawnVehicle closes here
            end
        end
    end)
end

function RemoveVehicle(vehiclePlate, vehicleName, garage)
    local playerId = GetPlayerServerId(PlayerId())
    local vehicleId = -1
    local allVehicles = ESX.Game.GetVehicles()
    for i, v in ipairs(allVehicles) do
        local vehicleProp = ESX.Game.GetVehicleProperties(v)
        if vehiclePlate == vehicleProp.plate or vehiclePlate == Entity(v).state.RealPlate then
            vehicleId = v
        end
    end
    if vehicleId ~= -1 then
        ------------------------- SAVED VEHICLE COORDS -------------------------
        local vCoords = GetEntityCoords(vehicleId)
        local vHeading = GetEntityHeading(vehicleId)
        local vehicleCoords = {
            ['posX'] = vCoords.x,
            ['posY'] = vCoords.y,
            ['posZ'] = vCoords.z,
            ['heading'] = vHeading
        }
        if not exports.vehicleGarage.GetPlayerInGarage() and not garage then
            return vfunc:Notify(playerId, 6000, 'error', 'Không thể cất phương tiện', 'Bạn chỉ có thể cất phương tiện khi đang đậu trong bất kỳ Garage nào đó.')
        end

        if #(GetEntityCoords(PlayerPedId()) - vCoords) > 40 then
            return vfunc:SendErrorMessage(playerId, 'Bạn ~r~không ở gần vị trí~w~ phương tiện bạn đang đậu.')
        end

        if GetResourceState('vTutorial'):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask('kd6') then
            exports.vTutorial:SetPlayerTask('kd6', true)
            TriggerEvent('vTutorial:client:StartTutorial')
        end

        ------------------------- SAVED VEHICLE COLOUR -------------------------
        local vProp = ESX.Game.GetVehicleProperties(vehicleId)

        local r, g, b = GetVehicleCustomPrimaryColour(vehicleId)
        local r2, g2, b2 = GetVehicleCustomSecondaryColour(vehicleId)
        local vehicleColour = {r = r, g = g, b = b}
        local vehicleColour2 = {r = r2, g = g2, b = b2}

        local vehicleHealth = {
            ['engine'] = vProp.engineHealth,
            ['body'] = vProp.bodyHealth,
            ['tank'] = vProp.tankHealth,
        }
        ------------------------- SAVED VEHICLE TIRES -------------------------
        local wheel_lf, wheel_rf, wheel_lm, wheel_rm, wheel_lr, wheel_rr, wheel_45, wheel_47 = 0, 0, 0, 0, 0, 0, 0, 0
        if IsVehicleTyreBurst(vehicleId, 0, false) == 1 then wheel_lf = 1 end
        if IsVehicleTyreBurst(vehicleId, 1, false) == 1 then wheel_rf = 1 end
        if IsVehicleTyreBurst(vehicleId, 2, false) == 1 then wheel_lm = 1 end
        if IsVehicleTyreBurst(vehicleId, 3, false) == 1 then wheel_rm = 1 end
        if IsVehicleTyreBurst(vehicleId, 4, false) == 1 then wheel_lr = 1 end
        if IsVehicleTyreBurst(vehicleId, 5, false) == 1 then wheel_rr = 1 end
        if IsVehicleTyreBurst(vehicleId, 45, false) == 1 then wheel_45 = 1 end
        if IsVehicleTyreBurst(vehicleId, 47, false) == 1 then wheel_47 = 1 end
        local vehicleTire = {
            { ["name"] = "wheel_lf", ["id"] = 0,  ["status"] = wheel_lf },
            { ["name"] = "wheel_rf", ["id"] = 1,  ["status"] = wheel_rf },
            { ["name"] = "wheel_lm", ["id"] = 2,  ["status"] = wheel_lm },
            { ["name"] = "wheel_rm", ["id"] = 3,  ["status"] = wheel_rm },
            { ["name"] = "wheel_lr", ["id"] = 4,  ["status"] = wheel_lr },
            { ["name"] = "wheel_rr", ["id"] = 5,  ["status"] = wheel_rr },
            { ["name"] = "wheel_45", ["id"] = 45, ["status"] = wheel_45 },
            { ["name"] = "wheel_47", ["id"] = 47, ["status"] = wheel_47 },
        }
        ------------------------- SAVED VEHICLE DOORS -------------------------
        local door_lf, door_rf, door_lr, door_rr, hood, trunk = 0, 0, 0, 0, 0, 0
        if IsVehicleDoorDamaged(vehicleId, 0) == 1 then door_lf = 1 end
        if IsVehicleDoorDamaged(vehicleId, 1) == 1 then door_rf = 1 end
        if IsVehicleDoorDamaged(vehicleId, 2) == 1 then door_lr = 1 end
        if IsVehicleDoorDamaged(vehicleId, 3) == 1 then door_rr = 1 end
        if IsVehicleDoorDamaged(vehicleId, 4) == 1 then hood = 1 end
        if IsVehicleDoorDamaged(vehicleId, 5) == 1 then trunk = 1 end
        local vehicleBody = {
            { ['name'] = 'door_lf', ['id'] = 0, ['status'] = door_lf },
            { ['name'] = 'door_rf', ['id'] = 1, ['status'] = door_rf },
            { ['name'] = 'door_lr', ['id'] = 2, ['status'] = door_lr },
            { ['name'] = 'door_rr', ['id'] = 3, ['status'] = door_rr },
            { ['name'] = 'hood',    ['id'] = 4, ['status'] = hood    },
            { ['name'] = 'trunk',   ['id'] = 5, ['status'] = trunk   },
        }
        ------------------------- SAVED VEHICLE WINDOWS -------------------------
        local window_lf, window_rf, window_lr, window_rr, window_lm, window_rm, window_sc, window_scr = 1, 1, 1, 1, 1, 1, 1, 1
        if IsVehicleWindowIntact(vehicleId, 0) ~= 1 then window_lf = 0 end
        if IsVehicleWindowIntact(vehicleId, 1) ~= 1 then window_rf = 0 end
        if IsVehicleWindowIntact(vehicleId, 2) ~= 1 then window_lr = 0 end
        if IsVehicleWindowIntact(vehicleId, 3) ~= 1 then window_rr = 0 end
        if IsVehicleWindowIntact(vehicleId, 4) ~= 1 then window_lm = 0 end
        if IsVehicleWindowIntact(vehicleId, 5) ~= 1 then window_rm = 0 end
        if IsVehicleWindowIntact(vehicleId, 6) ~= 1 then window_sc = 0 end
        if IsVehicleWindowIntact(vehicleId, 7) ~= 1 then window_scr = 0 end
        local vehicleWindows = {
            { ['name'] = 'window_lf',  ['id'] = 0, ['status'] = window_lf  },
            { ['name'] = 'window_rf',  ['id'] = 1, ['status'] = window_rf  },
            { ['name'] = 'window_lr',  ['id'] = 2, ['status'] = window_lr  },
            { ['name'] = 'window_rr',  ['id'] = 3, ['status'] = window_rr  },
            { ['name'] = 'window_lm',  ['id'] = 4, ['status'] = window_lm  },
            { ['name'] = 'window_rm',  ['id'] = 5, ['status'] = window_rm  },
            { ['name'] = 'window_sc',  ['id'] = 6, ['status'] = window_sc  },
            { ['name'] = 'window_scr', ['id'] = 7, ['status'] = window_scr },
        }
        -- local fuel = Entity(vehicleId).state.fuel
        -- local fuel = exports["frkn-fuelstationv4"]:GetFuel(vehicleId)

        local fuel = vCore.Vehicle.GetFuel(vehicleId)

        if not fuel then
            Entity(vehicleId).state:set('Fuel', 100, true)
            fuel = 100
        end
        print('Sendding vehicleDirt:saveDirtLevel', vehiclePlate, GetVehicleDirtLevel(vehicleId))
        TriggerServerEvent('vehicleDirt:saveDirtLevel', vehiclePlate, GetVehicleDirtLevel(vehicleId))
        Wait(100)

        Citizen.CreateThread(function() -- Flattened Logic
            local callback = lib.callback.await('vehiclePersonal:server:UpdateStatusDespawn', false, vehiclePlate, vehicleCoords, vehicleColour, vehicleColour2, vehicleTire, vehicleBody, vehicleWindows, vehicleHealth, fuel, garage or exports.vehicleGarage.GetPlayerInGarage())
            
            if callback then
                TriggerServerEvent('vehiclePersonal:server:DeleteEntityVehicle', vehiclePlate)
                vfunc:SendClientMessage(playerId, 255, 255, 255, ('~y~Vehicle Personal~w~: Bạn đã cất phương tiện ~y~%s~w~ vào Garage.'):format(stringUpper(vehicleName)))

                local LogData = {
                    color = 'red',
                    title = ('%s - Despawn Vehicle'):format(vehiclePlate),
                    content = ('Đã được cất vào bởi %s.\n\n\
                                Health hiện tại:\n\
                                Body: %s\n\
                                Engine: %s\n\
                                Tank: %s'):format(LocalPlayer.state.playerName, vProp.engineHealth, vProp.bodyHealth, vProp.tankHealth)
                }
                TriggerServerEvent('AdminLog:server:AddLog', 'vehicles', LogData.color, LogData.title, LogData.content)
            end
        end)
    else
        Citizen.CreateThread(function()
            lib.callback.await('vehiclePersonal:server:UpdateOnlyStatusDespawn', false, vehiclePlate)
        end)
    end
end

RegisterNetEvent('VehicleCore:client:SetVehicleStatus', function(name, plate, body, windows, fuel, tuner_data)
    Wait(3000)
    local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 300, true)
    for _, data in pairs(vehicles) do
        local vehicleId = data.vehicle
        if StringTrim(GetVehicleNumberPlateText(vehicleId)) == StringTrim(plate) then
            SetVehicleDoorsLocked(vehicleId, 2)
            Entity(vehicleId).state:set('Locked', true, true)
            Entity(vehicleId).state:set('PlayerVehicle', true, true)

            print(json.decode(tuner_data))

            ------------------ PREPARE ------------------
            SetVehicleModKit(vehicleId, 0)
            Wait(200) -- wait vehicle setup to finish

            ------------------ BODY DOORS (broken) ------------------
            local vMod = json.decode(tuner_data)
            if vMod then
                for id, broken in pairs(vMod.doorsBroken or {}) do
                    if broken then
                        SetVehicleDoorBroken(vehicleId, tonumber(id), false)
                    end
                end

                ------------------ WINDOWS ------------------
                for id, broken in pairs(vMod.windowsBroken or {}) do
                    if broken then
                        SmashVehicleWindow(vehicleId, tonumber(id))
                    else
                        FixVehicleWindow(vehicleId, tonumber(id))
                    end
                end

                ------------------ VEHICLE STATE ------------------
                Entity(vehicleId).state:set('fuel', fuel, true)
                SetVehicleBodyHealth(vehicleId, vMod.bodyHealth or 1000.0)
                SetVehicleEngineHealth(vehicleId, vMod.engineHealth or 1000.0)
                SetVehiclePetrolTankHealth(vehicleId, vMod.tankHealth or 1000.0)
                -- SetVehicleDirtLevel(vehicleId, vMod.dirtLevel or 0.0)

                
                ------------------ COLORS ------------------
                if vMod.color1 or vMod.color2 then
                    local primaryIndex, secondaryIndex = 0, 0

                    -- Primary color
                    if vMod.color1 then
                        if type(vMod.color1) == "table" then
                            SetVehicleCustomPrimaryColour(vehicleId, vMod.color1[1], vMod.color1[2], vMod.color1[3])
                        elseif type(vMod.color1) == "number" then
                            primaryIndex = vMod.color1
                        end
                    end

                    -- Secondary color
                    if vMod.color2 then
                        if type(vMod.color2) == "table" then
                            SetVehicleCustomSecondaryColour(vehicleId, vMod.color2[1], vMod.color2[2], vMod.color2[3])
                        elseif type(vMod.color2) == "number" then
                            secondaryIndex = vMod.color2
                        end
                    end

                    -- Apply indexed colors only if one or both are numbers
                    if type(vMod.color1) == "number" or type(vMod.color2) == "number" then
                        SetVehicleColours(vehicleId, primaryIndex, secondaryIndex)
                    end
                end


                if vMod.pearlescentColor and vMod.wheelColor then
                    SetVehicleExtraColours(vehicleId, vMod.pearlescentColor, vMod.wheelColor)
                end

                if vMod.dashboardColor then
                    SetVehicleDashboardColour(vehicleId, vMod.dashboardColor)
                end
                if vMod.interiorColor then
                    SetVehicleInteriorColour(vehicleId, vMod.interiorColor)
                end

                ------------------ PLATES ------------------
                if vMod.plateIndex then
                    SetVehicleNumberPlateTextIndex(vehicleId, vMod.plateIndex)
                end

                ------------------ WINDOW TINT ------------------
                if vMod.windowTint and vMod.windowTint ~= -1 then
                    SetVehicleWindowTint(vehicleId, vMod.windowTint)
                end

                ------------------ MAIN MODS ------------------
                if vMod.modSpoilers      and vMod.modSpoilers     ~= -1 then SetVehicleMod(vehicleId, 0, vMod.modSpoilers) end
                if vMod.modFrontBumper   and vMod.modFrontBumper  ~= -1 then SetVehicleMod(vehicleId, 1, vMod.modFrontBumper) end
                if vMod.modRearBumper    and vMod.modRearBumper   ~= -1 then SetVehicleMod(vehicleId, 2, vMod.modRearBumper) end
                if vMod.modSideSkirt     and vMod.modSideSkirt    ~= -1 then SetVehicleMod(vehicleId, 3, vMod.modSideSkirt) end
                if vMod.modExhaust       and vMod.modExhaust      ~= -1 then SetVehicleMod(vehicleId, 4, vMod.modExhaust) end
                if vMod.modFrame         and vMod.modFrame        ~= -1 then SetVehicleMod(vehicleId, 5, vMod.modFrame) end
                if vMod.modGrille        and vMod.modGrille       ~= -1 then SetVehicleMod(vehicleId, 6, vMod.modGrille) end
                if vMod.modHood          and vMod.modHood         ~= -1 then SetVehicleMod(vehicleId, 7, vMod.modHood) end
                if vMod.modFender        and vMod.modFender       ~= -1 then SetVehicleMod(vehicleId, 8, vMod.modFender) end
                if vMod.modRightFender   and vMod.modRightFender  ~= -1 then SetVehicleMod(vehicleId, 9, vMod.modRightFender) end
                if vMod.modRoof          and vMod.modRoof         ~= -1 then SetVehicleMod(vehicleId, 10, vMod.modRoof) end

                if vMod.modEngine        and vMod.modEngine       ~= -1 then SetVehicleMod(vehicleId, 11, vMod.modEngine) end
                if vMod.modBrakes        and vMod.modBrakes       ~= -1 then SetVehicleMod(vehicleId, 12, vMod.modBrakes) end
                if vMod.modTransmission  and vMod.modTransmission ~= -1 then SetVehicleMod(vehicleId, 13, vMod.modTransmission) end
                if vMod.modHorns         and vMod.modHorns        ~= -1 then SetVehicleMod(vehicleId, 14, vMod.modHorns) end
                if vMod.modSuspension    and vMod.modSuspension   ~= -1 then SetVehicleMod(vehicleId, 15, vMod.modSuspension) end
                if vMod.modArmor         and vMod.modArmor        ~= -1 then SetVehicleMod(vehicleId, 16, vMod.modArmor) end

                if vMod.modTurbo ~= nil then
                    ToggleVehicleMod(vehicleId, 18, vMod.modTurbo)
                end

                ------------------ LIGHTS ------------------
                if vMod.modXenon ~= nil and vMod.modXenon then
                    ToggleVehicleMod(vehicleId, 22, true)
                else
                    if vMod.xenonColor ~= nil then
                        ToggleVehicleMod(vehicleId, 22, true)
                    end
                end

                if vMod.xenonColor ~= nil then
                    local color = tonumber(vMod.xenonColor)
                    if color >= 0 and color <= 255 then
                        SetVehicleXenonLightsColor(vehicleId, color)
                    else
                        SetVehicleXenonLightsColor(vehicleId, -1)
                    end
                end


                ------------------ WHEELS ------------------
                if vMod.wheels ~= nil then
                    SetVehicleWheelType(vehicleId, vMod.wheels)
                    if vMod.modFrontWheels and vMod.modFrontWheels ~= -1 then
                        SetVehicleMod(vehicleId, 23, vMod.modFrontWheels, vMod.modCustomFrontWheels or false)
                    end
                    if vMod.modBackWheels and vMod.modBackWheels ~= -1 then
                        SetVehicleMod(vehicleId, 24, vMod.modBackWheels, vMod.modCustomBackWheels or false)
                    end
                end

                ------------------ NEONS ------------------
                if vMod.neonEnabled then
                    for i = 0, 3 do
                        SetVehicleNeonLightEnabled(vehicleId, i, vMod.neonEnabled[i+1] or false)
                    end
                end
                if vMod.neonColor then
                    SetVehicleNeonLightsColour(vehicleId, vMod.neonColor[1], vMod.neonColor[2], vMod.neonColor[3])
                end

                ------------------ SMOKE ------------------
                if vMod.modSmokeEnabled ~= nil then
                    ToggleVehicleMod(vehicleId, 20, vMod.modSmokeEnabled == true or vMod.modSmokeEnabled == 1)
                    if vMod.tyreSmokeColor then
                        SetVehicleTyreSmokeColor(vehicleId, vMod.tyreSmokeColor[1], vMod.tyreSmokeColor[2], vMod.tyreSmokeColor[3])
                    end
                end

                ------------------ OTHER SMALL MODS ------------------
                if vMod.modPlateHolder   and vMod.modPlateHolder   ~= -1 then SetVehicleMod(vehicleId, 25, vMod.modPlateHolder) end
                if vMod.modVanityPlate   and vMod.modVanityPlate   ~= -1 then SetVehicleMod(vehicleId, 26, vMod.modVanityPlate) end
                if vMod.modTrimA         and vMod.modTrimA         ~= -1 then SetVehicleMod(vehicleId, 27, vMod.modTrimA) end
                if vMod.modOrnaments     and vMod.modOrnaments     ~= -1 then SetVehicleMod(vehicleId, 28, vMod.modOrnaments) end
                if vMod.modDashboard     and vMod.modDashboard     ~= -1 then SetVehicleMod(vehicleId, 29, vMod.modDashboard) end
                if vMod.modDial          and vMod.modDial          ~= -1 then SetVehicleMod(vehicleId, 30, vMod.modDial) end
                if vMod.modDoorSpeaker   and vMod.modDoorSpeaker   ~= -1 then SetVehicleMod(vehicleId, 31, vMod.modDoorSpeaker) end
                if vMod.modSeats         and vMod.modSeats         ~= -1 then SetVehicleMod(vehicleId, 32, vMod.modSeats) end
                if vMod.modSteeringWheel and vMod.modSteeringWheel ~= -1 then SetVehicleMod(vehicleId, 33, vMod.modSteeringWheel) end
                if vMod.modShifterLeavers and vMod.modShifterLeavers ~= -1 then SetVehicleMod(vehicleId, 34, vMod.modShifterLeavers) end
                if vMod.modSpeakers      and vMod.modSpeakers      ~= -1 then SetVehicleMod(vehicleId, 36, vMod.modSpeakers) end
                if vMod.modEngineBlock   and vMod.modEngineBlock   ~= -1 then SetVehicleMod(vehicleId, 39, vMod.modEngineBlock) end
                if vMod.modAirFilter     and vMod.modAirFilter     ~= -1 then SetVehicleMod(vehicleId, 40, vMod.modAirFilter) end
                if vMod.modStruts        and vMod.modStruts        ~= -1 then SetVehicleMod(vehicleId, 41, vMod.modStruts) end
                if vMod.modArchCover     and vMod.modArchCover     ~= -1 then SetVehicleMod(vehicleId, 42, vMod.modArchCover) end
                if vMod.modAerials       and vMod.modAerials       ~= -1 then SetVehicleMod(vehicleId, 43, vMod.modAerials) end
                if vMod.modTrimB         and vMod.modTrimB         ~= -1 then SetVehicleMod(vehicleId, 44, vMod.modTrimB) end
                if vMod.modTank          and vMod.modTank          ~= -1 then SetVehicleMod(vehicleId, 45, vMod.modTank) end
                if vMod.modWindows       and vMod.modWindows       ~= -1 then SetVehicleMod(vehicleId, 46, vMod.modWindows) end

                ------------------ LIVERIES ------------------
                if vMod.modLivery and vMod.modLivery ~= -1 then
                    if GetVehicleLiveryCount(vehicleId) > 0 then
                        SetVehicleLivery(vehicleId, vMod.modLivery)
                    else
                        SetVehicleMod(vehicleId, 48, vMod.modLivery)
                    end
                end
                if vMod.modRoofLivery and vMod.modRoofLivery ~= -1 then
                    SetVehicleRoofLivery(vehicleId, vMod.modRoofLivery)
                end

                
                if vMod.modLightbar and vMod.modLightbar ~= -1 then
                    SetVehicleMod(vehicleId, 49, vMod.modLightbar, false)
                end

                if vMod.modTrunk and vMod.modTrunk ~= -1 then
                    SetVehicleMod(vehicleId, 37, vMod.modTrunk, false)
                end

                if vMod.modHydrolic and vMod.modHydrolic ~= -1 then
                    SetVehicleMod(vehicleId, 38, vMod.modHydrolic, false)
                end

                if vMod.modAPlate and vMod.modAPlate ~= -1 then
                    SetVehicleMod(vehicleId, 35, vMod.modAPlate, false)
                end

                ------------------ EXTRA MODS ------------------
                if vMod.extras then
                    for id, enabled in pairs(vMod.extras) do
                        if enabled == 1 or enabled == true then
                            SetVehicleExtra(vehicleId, tonumber(id), 0) -- 0 = turn on
                        else
                            SetVehicleExtra(vehicleId, tonumber(id), 1) -- 1 = turn off
                        end
                    end
                end
                -- Handle tyres can burst toggle
                if vMod.tyresCanBurst ~= nil then
                    SetVehicleTyresCanBurst(vehicleId, vMod.tyresCanBurst == 1 or vMod.tyresCanBurst == true)
                end
            end
        end
    end
end)


Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if findVehicle then
            if vehicleBlip then
                RemoveBlip(vehicleBlip)
            end
            findVehicle = false
            vehicleBlip = AddBlipForCoord(findVehicleCoords)
            SetBlipRoute(vehicleBlip, true)
            SetBlipRouteColour(vehicleBlip, 1)
            SetBlipSprite(vehicleBlip, 225)
            SetBlipColour(vehicleBlip, 1)
            SetBlipDisplay(vehicleBlip, 4)
            SetBlipScale(vehicleBlip, 1.2)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString("Vi tri "..findVehicleName)
            EndTextCommandSetBlipName(vehicleBlip)
        end

        if not findVehicle and vehicleBlip ~= 0 then
            local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
            local playerCoords = GetEntityCoords(playerPed)
            local distance = #(findVehicleCoords - playerCoords)
            if distance < 500 then
                Sleep = 3
                if distance < 3 then
                    RemoveBlip(vehicleBlip)
                    vehicleBlip = 0
                    findVehicleCoords = -1
                end

                if distance < 50 then
                    DrawMarker(1, findVehicleCoords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 4.0, 4.0, 4.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function SelectPayment(playerId, price, plate, reason)
    local price = tonumber(price)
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
                TriggerServerEvent('vehiclePersonal:server:PaymentPocket', playerId, price)
                TriggerServerEvent('vehiclePersonal:server:RenewVehicleRental', playerId, price, plate)
                ESX.UI.Menu.CloseAll()
            end
        elseif data.value == 'payment_bank' then
            for i=1, #ESX.GetPlayerData().accounts, 1 do
                if ESX.GetPlayerData().accounts[i].name == 'bank' then
                    local bankAccount = ESX.GetPlayerData().accounts[i].money
                    if tonumber(bankAccount) < tonumber(price) then
                        return vfunc:SendClientMessage(playerId, 255, 255, 255,  "~r~Warning~w~: Bạn ~r~không có đủ~w~ tiền trong ngân hàng để thanh toán.")
                    else
                        TriggerServerEvent('vehiclePersonal:server:PaymentBank', playerId, price, reason)
                        TriggerServerEvent('vehiclePersonal:server:RenewVehicleRental', playerId, price, plate)
                        ESX.UI.Menu.CloseAll()
                    end
                end
            end
        end
    end, function(data, menu)
        menu.close()
    end)
end

RegisterNetEvent('vehiclePersonal:client:SendMessageRental', function(playerId, msg)
    vfunc:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255,  "~y~Renew Rental~w~: Bạn đã gia hạn phương tiện ~g~thành công~w~.")
    vfunc:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255,  ("~s~Thời gian phương tiện sẽ hết hạn vào lúc ~y~%s~s~."):format(msg))
end)

function MechGarageInfo(playerId, data)
    local elements = {
        head = {'Doanh nghiệp', 'Thời gian lấy xe', 'Chi phí', 'Người đã đưa xe vào Gara'},
        rows = {}
    }
    local business = nil
    if data.gara == 'system' then
        business = 'Mechanic Garage - Strawberry'
    end
    table.insert(elements.rows, {
        data = {type = 'system'},
        cols = {
            business, data.time, '$'..format_int(data.price), data.mechanic,
        }
    })
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'Mechanic_Service', elements, function(data, menu)
    end, function(data, menu)
        menu.close()
    end)
end



local actor = vCore.Actor.Create({
    model = 'g_m_y_ballasout_01',
    coords = vec3(-472.13, -627.31, 30.17),
    heading = 355.0,
    anim = { 
        dict = 'amb@world_human_smoking@male@male_a@idle_a', 
        clip = 'idle_a' 
    },
    options = {
        {
            label = 'Open Menu Car',
            icon = 'fa-solid fa-comment',
            distance = 2.5,
            onSelect = function()
                Panel:VehicleMenu('personal')
                vCore.UI.Notify({title = 'Acess Menu' , position = "bottom"})
                
            end
        }
    }
})


AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    
    vCore.Actor.Delete(actor)
end)