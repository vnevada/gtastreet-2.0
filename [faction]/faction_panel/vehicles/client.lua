local FactionVehicle = {}
local v = exports.core_function
local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

function SCM(playerId, msg)
    v:SendClientMessage(playerId, 255, 255, 255,  msg)
end

RegisterCommand('fvehicles', function(source)
    source = cache.serverId
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    FactionVehicle:SelectFaction(source)
end)

function FactionVehicle:SelectFaction(playerId)
    local elements = {
        head = {'', 'SELECT FACTION - EDIT',''},
        rows = {}
    }

    local FactionData = GetFactionData()

    table.insert(elements.rows, {
        data = {},
        cols = {
            'Tag & Type', 'Faction Name', '',
        }
    })
    --------------- Government ---------------
    for i = 1, #FactionData do
        if FactionData[i].type == 'gov' then
            local type = 'Government'
            if FactionData[i].tag then
                table.insert(elements.rows, {
                    data = {tag = FactionData[i].tag},
                    cols = {
                        FactionData[i].tag .. ' / ' .. type, FactionData[i].name, '{{Chọn|button_select}}',
                    }
                })
            end
        end
    end
    --------------- Company ---------------
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '',
        }
    })
    for i = 1, #FactionData do
        if FactionData[i].type == 'company' then
            local type = 'Company'
            table.insert(elements.rows, {
                data = {tag = FactionData[i].tag},
                cols = {
                    FactionData[i].tag .. ' / ' .. type, FactionData[i].name, '{{Chọn|button_select}}',
                }
            })
        end
    end
    --------------- Gang ---------------
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '',
        }
    })
    for i = 1, #FactionData do
        if FactionData[i].type == 'gang' then
            local type = 'Gang'
            table.insert(elements.rows, {
                data = {tag = FactionData[i].tag},
                cols = {
                    FactionData[i].tag .. ' / ' .. type, FactionData[i].name, '{{Chọn|button_select}}',
                }
            })

        end
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionVehicle_SelectFaction', elements, function(data, menu)
        if data.value == 'button_select' then
            local tag = data.data.tag
            FactionVehicle:SelectGarageFaction(playerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionVehicle:SelectGarageFaction(playerId, tag)
    local elements = {
        head = {'', 'EDIT FACTION GARAGE', '',},
        rows = {}
    }
    local FactionData = GetFactionData()

    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            if FactionData[i].garage ~= '[]' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Garage', 'Vị trí', '',
                    }
                })
                garage = json.decode(FactionData[i].garage)
                for g = 1, #garage do
                    local zoneName = zones[GetNameOfZone(garage[g].coords.x, garage[g].coords.y, garage[g].coords.z)]
                    local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(garage[g].coords.x, garage[g].coords.y, garage[g].coords.z))
                    for v = 1, #garage do
                        table.insert(elements.rows, {
                            data = {garageId = garage[g].id},
                            cols = {
                                garage[g].id, ('%s, %s'):format(streetName, zoneName), '{{Chỉnh sửa|button_edit}}',
                            }
                        })
                    end
                end
            end
        end
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionVehicle_SelectGarageFaction', elements, function(data, menu)
        if data.value == 'button_edit' then
            FactionVehicle:ManageVehicle(playerId, tag, data.data.garageId)
        end
    end, function(data, menu)
        menu.close()
    end) 
end


function FactionVehicle:ManageVehicle(playerId, tag, id)
    local elements = {
        head = {'', ('%s GARAGE #%s'):format(tag, id), '',},
        rows = {}
    }

    local vehiclePersonal = exports.vehicleCore.GetVehiclePersonalData()

    if #vehiclePersonal > 0 then

        table.insert(elements.rows, {
            data = {tag = tag},
            cols = {
               'Phương tiện', 'Lần cuối sử dụng', '',
            }
        })
        for i = 1, #vehiclePersonal do
            
            if vehiclePersonal[i].type == tag and string.match(vehiclePersonal[i].identifier, id) then
                local name = vehiclePersonal[i].name
                if name == 'police' then name = 'Police Cruiser' end

                local lastDriver = vehiclePersonal[i].lastDriver
                if lastDriver == nil then lastDriver = 'Không có' end

                table.insert(elements.rows, {
                    data = {tag = tag, plate = vehiclePersonal[i].plate},
                    cols = {
                        ('%s (%s)'):format(name:gsub("^%l", string.upper), vehiclePersonal[i].plate), lastDriver, '{{Xóa phương tiện|button_remove}}',
                    }
                })
            end
        end
    else
        table.insert(elements.rows, {
            data = {tag = tag},
            cols = {
               '', 'Chưa có phương tiện nào cả', '',
            }
        })
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Tạo thêm phương tiện|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionVehicle_ManageVehicle', elements, function(data, menu)
        if data.value == 'button_create' then
            local input = lib.inputDialog('Tạo phương tiện cho Faction', {'Nhập tên phương tiện'})

            if not input then return end
            local vehicleName = GetHashKey(tostring(input[1]))
            if GetDisplayNameFromVehicleModel(vehicleName) ~= 'CARNOTFOUND' then
                TriggerServerEvent('FactionVehicle:server:CreateVehicle', input[1], tag, id)
                menu.close()
                FactionVehicle:SelectGarageFaction(playerId, tag)
            else
                SCM(playerId, ('~r~Warning~w~: Phương tiện ~r~%s~w~ không hợp lệ, hãy kiểm tra lại.'):format(input[1]))
            end
        elseif data.value == 'button_remove' then
            TriggerServerEvent('FactionVehicle:server:RemoveVehicle', data.data.plate, tag)
            menu.close()
            FactionVehicle:SelectGarageFaction(playerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end)
end