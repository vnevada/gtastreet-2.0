local FactionEdit = {}
local v = exports.core_function

local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[Faction Panel] vCore loaded successfully!')
end)

local businessType = {
    {type = 'mart', name = 'Mart'},
    {type = 'clothing', name = 'Clothing'},
    {type = 'food', name = 'Food'},
    {type = 'electronic', name = 'Electronic'},
    {type = 'dealership', name = 'Dealership'},
    {type = 'barbershop', name = 'Barbershop'},
    {type = 'tattooshop', name = 'Tattooshop'},
    {type = 'furniture', name = 'Furniture'},
    {type = 'trucker', name = 'Trucker'},
    {type = 'mechanic', name = 'Mechanic'},
    {type = 'private', name = 'Private'},
}

function SCM(playerId, msg)
    v:SendClientMessage(playerId, 255, 255, 255,  msg)
end

RegisterNetEvent('FactionEdit:client:SCM', function(playerId, msg)
    TriggerEvent('chatMessage', "", {255, 255, 255}, msg)
end)

local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

function draw3dText(coords, rgb, text)
    local r, g, b = nil, nil, nil
    local count = 1
    for token in string.gmatch(rgb, "[^%s]+") do
        if r == nil and count == 1 then r = token:gsub(',', '') end
        if g == nil and count == 2 then g = token:gsub(',', '') end
        if b == nil and count == 3 then b = token:gsub(',', '') end
        count = count + 1  
    end
    SetTextColour(tonumber(r), tonumber(g), tonumber(b), 255)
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

------------------------------------------------------------------------------------------
--------------------------------------- UPDATE DATA --------------------------------------
------------------------------------------------------------------------------------------

local FactionData = {}

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
    ESX.PlayerLoaded = true
    TriggerServerEvent("FactionData:server:GetAllData", GetPlayerServerId(PlayerId()))
end)
RegisterNetEvent('FactionData:client:UpdateData', function(data)
    FactionData = data
end)

TriggerEvent('chat:addSuggestion', '/fedit', 'Dùng để điều chỉnh Faction')


function ExportFactionData()
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    Wait(100)
    return FactionData
end

------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

function GetFactionData()
    return FactionData
end

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if LocalPlayer.state.factionType == 'gov' then
                Sleep = 1000
                if json.encode(FactionData) == '[]' then
                    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
                end
                for i=1, #FactionData, 1 do
                    local playerPed = PlayerPedId()
                    local coords = GetEntityCoords(playerPed)
                    if FactionData[i].garage ~= '[]' then
                        garage = json.decode(FactionData[i].garage)
                        for g = 1, #garage do
                            local garageCoords = vector3(garage[g].coords.x, garage[g].coords.y, garage[g].coords.z)
                            local distance = #(coords - garageCoords)
                            if distance < 10 then
                                Sleep = 0
                                -- if distance < 2 and LocalPlayer.state.factionName == FactionData[i].name then
                                --     -- exports['core_function']:ShowNotice('Bam phim ~g~E~w~ de lay phuong tien')
                                --     -- if IsControlPressed(0, Keys['E']) then
                                --     --     ShowPlayerGarage(cache.serverId, FactionData[i].tag, garage[g].id)
                                --     -- end
                                -- end
                                draw3dText(garageCoords, FactionData[i].colour, ('%s~w~ Garage (#%s)~n~Su dung /v flist'):format(FactionData[i].tag, garage[g].id))
                            end
                            local r, g, b = nil, nil, nil
                            local count = 1
                            for token in string.gmatch(FactionData[i].colour, "[^%s]+") do
                                if r == nil and count == 1 then r = token:gsub(',', '') end
                                if g == nil and count == 2 then g = token:gsub(',', '') end
                                if b == nil and count == 3 then b = token:gsub(',', '') end
                                count = count + 1  
                            end
                            DrawMarker(1, garageCoords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 2.0, 2.0, 2.0, tonumber(r), tonumber(g), tonumber(b), 230, false, true, 2, false, nil, nil, false)
                        end
                    end
                    if FactionData[i].locker ~= '[]' then
                        locker = json.decode(FactionData[i].locker)
                        for g = 1, #locker do
                            local lockerCoords = vector3(locker[g].coords.x, locker[g].coords.y, locker[g].coords.z)
                            local distance = #(coords - lockerCoords)
                            if distance < 10 then
                                Sleep = 0
                                if distance < 2 and LocalPlayer.state.factionName == FactionData[i].name then
                                    exports['core_function']:ShowNotice('Bam phim ~g~E~w~ de mo tu do')
                                    if IsControlPressed(0, Keys['E']) then
                                        ShowPlayerLocker(cache.serverId, FactionData[i].tag, FactionData[i].category, locker[g].id)
                                    end
                                end
                                draw3dText(lockerCoords, FactionData[i].colour, ('%s~w~ Locker (#%s)'):format(FactionData[i].tag, locker[g].id))
                            end
                            local r, g, b = nil, nil, nil
                            local count = 1
                            for token in string.gmatch(FactionData[i].colour, "[^%s]+") do
                                if r == nil and count == 1 then r = token:gsub(',', '') end
                                if g == nil and count == 2 then g = token:gsub(',', '') end
                                if b == nil and count == 3 then b = token:gsub(',', '') end
                                count = count + 1  
                            end
                            DrawMarker(32, lockerCoords, 0, 0, 0, 0.0, 0, 0, 0.5, 0.5, 0.5, tonumber(r), tonumber(g), tonumber(b), 230, true, true, 2, false, nil, nil, false)
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)


RegisterCommand('facedit', function(source, args)
    source = cache.serverId
    if v:GetPlayerAdmin() < 5  then return v:noAccess(5) end
    FactionEdit:SelectFaction(source)
end)

function FactionEdit:SelectFaction(playerId)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'SELECT FACTION - EDIT',''},
        rows = {}
    }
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
    -------------------------------
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '' , '{{Tạo|createfaction}}',
        }
    })
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_SelectFaction', elements, function(data, menu)
        if data.value == 'button_select' then
            local tag = data.data.tag
            FactionEdit:EditFaction(playerId, tag)
        elseif data.value == 'createfaction' then
            local input = lib.inputDialog('Create', {
                        { type = 'input', label = 'Faction Name', description = 'Nhập tên tổ chức, e.g: Los Santos Police Department', required = true},
                        { type = 'input', label = 'Faction Tag', description = 'Nhập tên ghi tắt của tổ chức, e.g: LSPD', icon = 'hashtag', required = true},
                        { type = 'select', label = 'Faction Type', options = {
                            { value = 'gov',     label = 'Government' },
                            { value = 'company', label = 'Company' },
                            { value = 'gang',    label = 'Gang'}
                    }},
                })
            if not input then return end
            local dataInput = {
                name = input[1],
                tags = input[2],
                type = input[3]
            }
            TriggerServerEvent('FactionEdit:server:Create', dataInput)
            menu.close()
            FactionEdit:SelectFaction(playerId)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFaction(playerId, tag)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION: '..tag,''},
        rows = {}
    }
    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            --------------------------------- NAME ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Name', FactionData[i].name, '{{Thay đổi|button_name}}',
                }
            })
            --------------------------------- TAGS ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Tag', FactionData[i].tag, '{{Thay đổi|button_tag}}',
                }
            })
            --------------------------------- TYPE ---------------------------------
            local type = ''
            if FactionData[i].type == 'gov' then type = 'Government'
            elseif FactionData[i].type == 'company' then type = 'Company'
            elseif FactionData[i].type == 'gang' then type = 'Gang' end
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Type', type, '{{Thay đổi|button_type}}',
                }
            })

            --------------------------------- CATEGORY ---------------------------------
            local category = 'Chưa được thiết lập'
            if FactionData[i].category then category = FactionData[i].category end
            if FactionData[i].type == 'gov' or FactionData[i].type == 'company' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Category', category:gsub("^%l", string.upper), '{{Thay đổi|button_category}}',
                    }
                })
            end
            --------------------------------- RBG COLOUR ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Colour', FactionData[i].colour, '{{Thay đổi|button_colour}}',
                }
            })
            --------------------------------- RANK ---------------------------------
            local rank = json.decode(FactionData[i].rank)
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Rank', ('Thiết lập Rank'):format(#rank), '{{Thay đổi|button_rank}}',
                }
            })
            --------------------------------- DIVISION ---------------------------------
            local division = json.decode(FactionData[i].division)
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                    'Division', ('Thiết lập Division'):format(#division), '{{Thay đổi|button_div}}',
                }
            })
            --------------------------------- PERMISSION ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag, type = FactionData[i].type},
                cols = {
                    'Permission', 'Thiết lập quyền hạn', '{{Quản lý|button_perm}}',
                }
            })
            --------------------------------- MEMBERS ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag, type = FactionData[i].type},
                cols = {
                    'Members', 'Quản lý thành viên', '{{Quản lý|button_members}}',
                }
            })
            --------------------------------- GARAGE ---------------------------------
            if FactionData[i].type == 'gov' then
                table.insert(elements.rows, {
                    data = {tag = tag, type = FactionData[i].type},
                    cols = {
                        'Garage', 'Quản lý Garage', '{{Quản lý|button_garage}}',
                    }
                })
            end
             --------------------------------- LOCKER ---------------------------------
            table.insert(elements.rows, {
                data = {tag = tag, type = FactionData[i].type},
                cols = {
                    'Locker', 'Quản lý Locker', '{{Quản lý|button_locker}}',
                }
            })
        end
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFaction', elements, function(data, menu)
        if data.value == 'button_name' then
            local input = lib.inputDialog('Edit Faction', {
               { type = 'input', label = 'Name', description = 'Nhập tên tổ chức, e.g: Los Santos Police Department', required = true},
            })
            if not input then return end
            TriggerServerEvent('FactionEdit:server:Edit', 'name', input[1], tag)
            menu.close()
            Wait(100)
            FactionEdit:EditFaction(playerId, tag)
        elseif data.value == 'button_tag' then
            local input = lib.inputDialog('Edit Faction', {
                { type = 'input', label = 'Faction Tag', description = 'Nhập tên ghi tắt của tổ chức, e.g: LSPD', icon = 'hashtag', required = true},
            })
            if not input then return end
            TriggerServerEvent('FactionEdit:server:Edit', 'tag', input[1], tag)
            ESX.UI.Menu.CloseAll()
            Wait(100)
            FactionEdit:EditFaction(playerId, input[1])
        elseif data.value == 'button_category' then
            local type = ''

            for i = 1, #FactionData do
                if FactionData[i].tag == tag then
                    if FactionData[i].type == 'gov' then type = 'gov'
                    elseif FactionData[i].type == 'company' then type = 'company'
                    elseif FactionData[i].type == 'gang' then type = 'gang' end
                end
            end        

            local input
            if type == 'gov' then
                input = lib.inputDialog('Edit Faction', {
                    { type = 'select', label = 'Category', options = {
                            { value = 'police',     label = 'Police' },
                            { value = 'medic',      label = 'Medic' },
                        }, required = true
                    }
                })
            else

                local options = {}
                for i = 1, #businessType do
                    table.insert(options, {value = businessType[i].type, label = businessType[i].name})
                end
                input = lib.inputDialog('Edit Faction', {
                    { type = 'select', label = 'Category', options = options, required = true }
                })
            end

            if not input then return end
            TriggerServerEvent('FactionEdit:server:Edit', 'category', input[1], tag)
            ESX.UI.Menu.CloseAll()
            Wait(200)
            FactionEdit:EditFaction(playerId, tag)
        elseif data.value == 'button_colour' then
            local input = lib.inputDialog('Edit Faction', {
                {type = 'color', label = 'Colour', default = 'rgb(255, 255, 255)', format = 'rgb'},
            })
            if not input then return end

            local ignore = 'rgb()'
            local colour = tostring(input[1]):gsub("["..ignore.."]+", "")
            TriggerServerEvent('FactionEdit:server:Edit', 'colour', colour, tag)
            ESX.UI.Menu.CloseAll()
            Wait(100)
            FactionEdit:EditFaction(playerId, tag)
        elseif data.value == 'button_type' then
            local input = lib.inputDialog('Edit Faction', {
                { type = 'select', label = 'Type', options = {
                        { value = 'gov',     label = 'Government' },
                        { value = 'company', label = 'Company' },
                        { value = 'gang',    label = 'Gang'}
                    }, required = true
                }
            })
            if not input then return end
            TriggerServerEvent('FactionEdit:server:Edit', 'type', input[1], tag)
            ESX.UI.Menu.CloseAll()
            Wait(100)
            FactionEdit:EditFaction(playerId, tag)
        elseif data.value == 'button_rank' then
            FactionEdit:EditFactionRank(playerId, tag)
        elseif data.value == 'button_div' then
            FactionEdit:EditFactionDivision(playerId, tag)
        elseif data.value == 'button_perm' then
            FactionEdit:EditFactionPermission(playerId, tag, data.data.type)
        elseif data.value == 'button_members' then
            FactionEdit:EditFactionMembers(playerId, tag, data.data.type)
        elseif data.value == 'button_garage' then
            FactionEdit:EditFactionGarage(playerId, tag, data.data.type)
        elseif data.value == 'button_locker' then
            FactionEdit:EditFactionLocker(playerId, tag, data.data.type)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFactionRank(playerId, tag)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION RANK: '..tag,''},
        rows = {}
    }
    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            if FactionData[i].rank ~= '[]' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Rank ID', 'Rank Name', '',
                    }
                })
                rank = json.decode(FactionData[i].rank)
                for v = 1, #rank do
                    if rank[v].id == #rank then
                        table.insert(elements.rows, {
                            data = {rankId = rank[v].id, rankName = rank[v].name},
                            cols = {
                                rank[v].id, rank[v].name, '{{Chỉnh sửa|button_edit}} {{Xóa|button_remove}}',
                            }
                        })
                    else
                        table.insert(elements.rows, {
                            data = {rankId = rank[v].id},
                            cols = {
                                rank[v].id, rank[v].name, '{{Chỉnh sửa|button_edit}}',
                            }
                        })
                    end
                end
            end
        end
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionRank', elements, function(data, menu)
        if data.value == 'button_create' then
            local input = lib.inputDialog('Create Faction Rank', {
                { type = 'input', label = 'Rank Name', description = 'Nhập tên Rank, e.g: Police Officer II', required = true},
            })
            if not input then return end
            TriggerServerEvent('FactionEdit:server:CreateRank', input[1], tag)
            ESX.UI.Menu.CloseAll()
            Wait(100)
            FactionEdit:EditFaction(playerId, tag)
            Wait(100)
            FactionEdit:EditFactionRank(playerId, tag)
        elseif data.value == 'button_edit' then
            local input = lib.inputDialog('Edit Faction Rank', {
                { type = 'input', label = 'Rank Name', description = 'Nhập tên Rank, e.g: Police Officer II', required = true},
            })
            if not input then return end
            local input = {
                id = data.data.rankId,
                name = input[1]
            }
            TriggerServerEvent('FactionEdit:server:Edit', 'rank', input, tag)
            ESX.UI.Menu.CloseAll()
            Wait(100)
            FactionEdit:EditFaction(playerId, tag)
            Wait(100)
            FactionEdit:EditFactionRank(playerId, tag)
        elseif data.value == 'button_remove' then
            local alert = lib.alertDialog({
                header = ('Xóa bỏ Rank: %s?'):format(data.data.rankName),
                content = 'Bạn chắc chắn là muốn xóa Rank này không?',
                centered = true,
                cancel = true,
                labels = {
                    cancel = 'Hủy bỏ',
                    confirm = 'Xóa'
                }
            })
            if alert == 'confirm' then
                TriggerServerEvent('FactionEdit:server:Remove', 'rank', data.data.rankId, tag)
            end
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionRank(playerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFactionDivision(playerId, tag)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION DIVISION: '..tag,''},
        rows = {}
    }
    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            if FactionData[i].division ~= '[]' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Division ID', 'Division Name', '',
                    }
                })
                division = json.decode(FactionData[i].division)
                for v = 1, #division do
                    if division[v].id == #division then
                        table.insert(elements.rows, {
                            data = {divisionId = division[v].id, divisionName = division[v].name},
                            cols = {
                                division[v].id, division[v].name, '{{Chỉnh sửa|button_edit}} {{Xóa|button_remove}}',
                            }
                        })
                    else
                        table.insert(elements.rows, {
                            data = {divisionId = division[v].id},
                            cols = {
                                division[v].id, division[v].name, '{{Chỉnh sửa|button_edit}}',
                            }
                        })
                    end
                end
            end
        end
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionDivision', elements, function(data, menu)
        if data.value == 'button_create' then
            local input = lib.inputDialog('Create Faction Division', {
                { type = 'input', label = 'Division Name', description = 'Nhập tên Division, e.g: GND, ASU...', required = true},
            })
            if not input then return end
            TriggerServerEvent('FactionEdit:server:CreateDivision', input[1], tag)
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionDivision(playerId, tag)
        elseif data.value == 'button_edit' then
            local input = lib.inputDialog('Edit Faction Division', {
                { type = 'input', label = 'Division Name', description = 'Nhập tên Division, e.g: GND, ASU...', required = true},
            })
            if not input then return end
            local input = {
                id = data.data.divisionId,
                name = input[1]
            }
            TriggerServerEvent('FactionEdit:server:Edit', 'division', input, tag)
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionDivision(playerId, tag)
        elseif data.value == 'button_remove' then
            local alert = lib.alertDialog({
                header = ('Xóa bỏ Division: %s?'):format(data.data.divisionName),
                content = 'Bạn chắc chắn là muốn xóa Division này không?',
                centered = true,
                cancel = true,
                labels = {
                    cancel = 'Hủy bỏ',
                    confirm = 'Xóa'
                }
            })
            if alert == 'confirm' then
                TriggerServerEvent('FactionEdit:server:Remove', 'division', data.data.divisionId, tag)
            end
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionDivision(playerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFactionPermission(playerId, tag, type)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION RANK: '..tag,''},
        rows = {}
    }
    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            if FactionData[i].permission ~= '[]' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Member Name', 'Permission', '',
                    }
                })
                permission = json.decode(FactionData[i].permission)
                
                for v = 1, #permission do
                    local perms = ''
                    if permission[v].invite     == 1 then perms = ('Invite | '):format(perms) end
                    if permission[v].rank       == 1 then perms = ('%sGive Rank | '):format(perms) end
                    if permission[v].division   == 1 then perms = ('%sGive Division | '):format(perms) end
                    if permission[v].locker     == 1 then perms = ('%sLocker | '):format(perms) end
                    if permission[v].radio      == 1 then perms = ('%sRadio | '):format(perms) end

                    table.insert(elements.rows, {
                        data = {name = permission[v].name},
                        cols = {
                            permission[v].name, perms:sub(1, -4), '{{Chỉnh sửa|button_edit}}',
                        }
                    })
                end
            end
        end
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionPermission', elements, function(data, menu)
        if data.value == 'button_create' then
            local input = lib.inputDialog('Add Permission', {
                { type = 'input', label = 'Tên thành viên', description = 'Nhập tên thành viên trong nhóm, e.g Cartier Kentral', required = true },
                { type = 'checkbox', label = 'Perms Invite' },
                { type = 'checkbox', label = 'Perms Give Rank' },
                { type = 'checkbox', label = 'Perms Give Division' },
                { type = 'checkbox', label = 'Perms Lockers' },
                { type = 'checkbox', label = 'Perms Radio' },


            })
            if not input then return end
            local input = {
                name        =   input[1],
                invite      =   input[2],
                rank        =   input[3],
                division    =   input[4],
                locker      =   input[5],
                radio       =   input[6],
            }
            ESX.TriggerServerCallback('FactionEdit:server:CreatePermission', function(cb)
                if cb.wrongName == true then SCM(playerId, ('~r~Warning~w~: Người chơi ~r~%s~w~ không tồn tại trong dữ liệu.'):format(input.name)) end
                if cb.wrongGroup == true then SCM(playerId, ('~r~Warning~w~: Người chơi ~r~%s~w~ không có trong tổ chức của bạn.'):format(input.name)) end
            end, input, tag, type)
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionPermission(playerId, tag)
        elseif data.value == 'button_edit' then
            local input = lib.inputDialog('Edit Faction Permission', {
                { type = 'checkbox', label = 'Perms Invite' },
                { type = 'checkbox', label = 'Perms Give Rank' },
                { type = 'checkbox', label = 'Perms Give Division' },
                { type = 'checkbox', label = 'Perms Lockers' },
                { type = 'checkbox', label = 'Perms Radio' },
            })
            if not input then return end
            local input = {
                name        =   data.data.name,
                invite      =   input[1],
                rank        =   input[2],
                division    =   input[3],
                locker    =     input[4],
                radio       =   input[5],
            }
            TriggerServerEvent('FactionEdit:server:Edit', 'permission', input, tag)
            ESX.UI.Menu.CloseAll()
            Wait(50)
            FactionEdit:EditFaction(playerId, tag)
            Wait(50)
            FactionEdit:EditFactionPermission(playerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFactionMembers(playerId, tag, type)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'Name', 'Rank & Division', '',    },
        rows = {}
    }
    
    local memberList = {}
    ESX.TriggerServerCallback('FactionEdit:server:GetPlayersFaction', function(cb)
        memberList = cb
    end, tag, type)
    Wait(300)
    for i = 1, #memberList do
        table.insert(elements.rows, {
            data = {name = memberList[i].name, identifier = memberList[i].identifier},
            cols = {
                memberList[i].name, ('%s - (%s)'):format(memberList[i].rank, memberList[i].div), '{{Kick|button_uninvite}}',
            }
        })
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionMembers', elements, function(data, menu)
        if data.value == 'button_uninvite' then
            local info = {
                kickBy = playerId,
                name = data.data.name,
                faction = tag,
            }
            TriggerServerEvent('FactionEdit:server:UninvitePlayer', data.data.identifier, type, info)
            SCM(playerId, ('~b~Faction~w~: Bạn đã ~b~kick %s~w~ ra khỏi tổ chức ~b~%s~w~.'):format(data.data.name, tag))
            menu.close()
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function FactionEdit:EditFactionGarage(playerId, tag, type)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION GARAGE', '',},
        rows = {}
    }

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
                        if garage[v].id == #garage then
                            table.insert(elements.rows, {
                                data = {garageId = garage[g].id},
                                cols = {
                                    garage[g].id, ('%s, %s'):format(streetName, zoneName), '{{Vị trí|button_edit}} {{Xóa|button_remove}}',
                                }
                            })
                        else
                            table.insert(elements.rows, {
                                data = {garageId = garage[g].id},
                                cols = {
                                    garage[g].id, ('%s, %s'):format(streetName, zoneName), '{{Vị trí|button_edit}}',
                                }
                            })
                        end
                    end
                end
            end
        end
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionGarage', elements, function(data, menu)
        if data.value == 'button_create' then
            local coords = GetEntityCoords(PlayerPedId())
            TriggerServerEvent('FactionEdit:server:CreateGarage', coords, tag)
            SCM(playerId, ('~b~Faction~w~: Bạn đã tạo thêm 1 Garage cho ~b~%s~w~.'):format(tag))
        elseif data.value == 'button_edit' then
            local coords = GetEntityCoords(PlayerPedId())
            TriggerServerEvent('FactionEdit:server:EditGarage', coords, data.data.garageId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function ShowPlayerGarage(playerId, tag, id)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    Wait(1000)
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
            if vehiclePersonal[i].type == tag and vehiclePersonal[i].identifier == 'garage'..id then
                local lastDriver = vehiclePersonal[i].lastDriver
                if lastDriver == nil then lastDriver = 'Không có' end
                if vehiclePersonal[i].status == 0 then
                    
                    table.insert(elements.rows, {
                        data = {tag = tag, plate = vehiclePersonal[i].plate},
                        cols = {
                            ('%s (%s)'):format(vehiclePersonal[i].name, vehiclePersonal[i].plate), lastDriver, '{{Lấy phương tiện|button_take}}',
                        }
                    })
                else
                    table.insert(elements.rows, {
                        data = {tag = tag},
                        cols = {
                            ('%s (%s)'):format(vehiclePersonal[i].name, vehiclePersonal[i].plate), lastDriver, ('Đã lấy ra bởi %s'):format(lastDriver),
                        }
                    })
                end
            end
        end
        for i = 1, #vehiclePersonal do
            if vehiclePersonal[i].type == tag and vehiclePersonal[i].identifier == 'garage'..id then
                if IsPedInAnyVehicle(PlayerPedId()) == 1 then
                    local vehicleId = GetVehiclePedIsIn(PlayerPedId())
                    if GetVehicleNumberPlateText(vehicleId) == vehiclePersonal[i].plate then
                        table.insert(elements.rows, {
                            data = {tag = tag, plate = vehiclePersonal[i].plate},
                            cols = {
                                '', '', '{{Cất phương tiện|button_put}}',
                            }
                        }) 
                    end
                end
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

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionVehicle_PlayerSelectVehicle', elements, function(data, menu)
        if data.value == 'button_take' then
            ESX.TriggerServerCallback('FactionVehicle:server:GetFactionVehicle', function(callback)
                if callback ~= nil then
                    local vehicle = callback
                    local allVehicles = ESX.Game.GetVehicles()
                    local vehicleAvailable = true
                    for i, v in ipairs(allVehicles) do
                        if GetVehicleNumberPlateText(v) == vehicle.plate then
                            vehicleAvailable = false
                        end
                    end
                    if vehicleAvailable then
                        local coords = GetEntityCoords(PlayerPedId())
                        local heading = GetEntityHeading(PlayerPedId())
                        ESX.Game.SpawnVehicle(vehicle.name, coords, heading, function(vehResults)
                            vehicleHealth = json.decode(vehicle.health)
                            if vehicleHealth.tank < 0 then vehicleHealth.tank = 1000.0 end
                            if vehicleHealth.engine < 0 then vehicleHealth.engine = -4000.0 end
                            if vehicleHealth.body < 500.0 then
                                SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                                SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                                SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                                SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                            end
                            vehicleColour = json.decode(vehicle.colour)

                            SetVehicleCustomPrimaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                            SetVehicleCustomSecondaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                                                        
                            ESX.Game.SetVehicleProperties(vehResults, {
                                plate = vehicle.plate,
            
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
                            SetVehicleDoorsLocked(vehicle, 1)
                            Entity(vehResults).state:set('Locked', false, true)
                            Entity(vehResults).state:set('PlayerVehicle', true, true)
                            Entity(vehResults).state:set('fuel', vehicle.fuel, true)
                            ESX.TriggerServerCallback('FactionVehicle:server:UpdateStatusSpawn', function(callback)
                                local windows = json.decode(callback.windows)
                                TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), vehicle.plate)
                                TaskWarpPedIntoVehicle(PlayerPedId() , vehResults, -1)


                                if vehicle.name == 'polmav' then
                                    SetVehicleLivery(vehResults, 0)
                                end

                                Wait(500)
                                for i, v in ipairs(windows) do 
                                    if v.status == 1 then FixVehicleWindow(vehResults, v.id) end
                                end
                                TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
                                menu.close()
                            end, vehicle.plate, playerId)
                            
                        end)
                    end
                end
            end, data.data.plate)
        elseif data.value == 'button_put' then
            local vehiclePlate = data.data.plate
            local vehicleId = -1
            local allVehicles = ESX.Game.GetVehicles()
            for i, v in ipairs(allVehicles) do
                if vehiclePlate == GetVehicleNumberPlateText(v) then
                    vehicleId = v
                end
            end
            Wait(200)
            ------------------------- SAVED VEHICLE COLOUR -------------------------
            local vProp = ESX.Game.GetVehicleProperties(vehicleId)

            local r, g, b = GetVehicleCustomPrimaryColour(vehicleId)
            local vehicleColour = {r = r, g = g, b = b}    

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
            local fuel = vCore.Vehicle.GetFuel(vehicleId)
            -- local fuel = exports["frkn-fuelstationv4"]:GetFuel(vehicleId)

            if not fuel then fuel = Entity(vehicleId).state.fuel end

            ESX.TriggerServerCallback('FactionVehicle:server:Despawn', function(callback)
                if callback then
                    menu.close()
                    TriggerEvent('VehicleControl:client:RemoveKey', vehiclePlate)
                    TriggerServerEvent('vehiclePersonal:server:DeleteEntityVehicle', playerId, vehiclePlate)
                    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
                    menu.close()
                end
            end, vehiclePlate, tag, vehicleCoords, vehicleColour, vehicleTire, vehicleBody, vehicleWindows, vehicleHealth, fuel)
            menu.close()
        end

    end, function(data, menu)
        menu.close()
    end)
end

function FactionEdit:EditFactionLocker(playerId, tag, type)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {'', 'EDIT FACTION LOCKER', '',},
        rows = {}
    }

    for i = 1, #FactionData do
        if FactionData[i].tag == tag then
            if FactionData[i].locker ~= '[]' then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                        'Locker', 'Locker Name', '',
                    }
                })
                locker = json.decode(FactionData[i].garage)
                for l = 1, #locker do
                    table.insert(elements.rows, {
                        data = {lockerId = locker[l].id},
                        cols = {
                            locker[l].id, ('%s - Locker #%s'):format(FactionData[i].tag, locker[l].id), '{{Thay đổi vị trí|button_edit}} {{Xóa|button_remove}}',
                        }
                    })
                end
            end
        end
    end

    table.insert(elements.rows, {
        data = {tag = tag},
        cols = {
            '', '', '{{Thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionEdit_EditFactionLocker', elements, function(data, menu)
        if data.value == 'button_create' then
            local coords = GetEntityCoords(PlayerPedId())
            TriggerServerEvent('FactionEdit:server:CreateLocker', coords, tag)
            SCM(playerId, ('~b~Faction~w~: Bạn đã tạo thêm 1 Locker cho ~b~%s~w~.'):format(tag))
        elseif data.value == 'button_edit' then
            local coords = GetEntityCoords(PlayerPedId())
            TriggerServerEvent('FactionEdit:server:EditLocker', coords, data.data.lockerId, tag)
        end
    end, function(data, menu)
        menu.close()
    end) 
end

function ShowPlayerLocker(playerId, tag, category, id)
    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
    local elements = {
        head = {('%s Locker #%s'):format(tag, id)},
        rows = {}
    }

    for i = 1, #FactionData do
        permission = json.decode(FactionData[i].permission)
        if FactionData[i].type == 'gov' and category == 'police' then
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Armour|button_armour}} {{Handcuff|button_handcuff}} {{Baton|button_nightstick}} {{Shield|button_policeshield}}',
                }
            })
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Tazer|button_tazer}} {{Beanbag|button_beanbag}} {{Spikes Long|button_spikelong}} {{Spikes Short|button_spikeshort}} {{Flashlight|button_flashlight}}',
                }
            })
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Light Armour|button_armour_light}} {{Medium Armour|button_armour_medium}} {{Heavy Armour|button_armour_heavy}}',
                }
            })
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                -- '{{Flashlight Comp|button_flashcomp}} {{6x Scope Comp|button_6xscope}} {{Parachute|button_parachute}} {{Binoculars|button_binoculars}}',
                '{{Parachute|button_parachute}} {{Binoculars|button_binoculars}}',
                }
            })

            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Equipment|button_equipment}} {{Ammo|button_takeammo}}',
                }
            })
            local perm = GetPlayerPermission(LocalPlayer.state.playerName)
            if perm.leader or perm.gun then
                table.insert(elements.rows, {
                    data = {tag = tag},
                    cols = {
                    '{{Weapons|button_weapons}} {{Medkit|button_medkit}}',
                    }
                })
            end
            break
        end
        if FactionData[i].type == 'gov' and category == 'medic' then
            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Fire Ext|button_fireext}} {{Flashlight|button_flashlight}} {{Wrench (Kềm)|button_wrench}} {{Battleaxe (Rìu)|button_battleaxe}}',
                }
            })

            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Medkit|button_medkit}} {{Parachute|button_parachute}} {{Binoculars|button_binoculars}}',
                }
            })

            table.insert(elements.rows, {
                data = {tag = tag},
                cols = {
                '{{Equipment|button_equipment}}',
                }
            })
            break
        end
    end


    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'FactionVehicle_PlayerSelectLocker', elements, function(data, menu)
        if data.value == 'button_equipment' then
            if LocalPlayer.state.factionBadgeNum == 0 then
                SCM(playerId,'~r~Warning~w~: Bạn ~r~không có Badge Number~w~ để mở tủ đồ cá nhân.')
            else
                TriggerServerEvent('FactionLocker:server:CreateStash', playerId, LocalPlayer.state.factionBadgeNum, LocalPlayer.state.factionTag)
                exports.ox_inventory:openInventory('stash', {id=('%s'):format(LocalPlayer.state.factionBadgeNum), owner= LocalPlayer.state.factionTag})

                menu.close()
            end
        elseif data.value == 'button_weapons' then
            local weapon = {
                {name = 'WEAPON_COMBATPISTOL', ammo = 'ammo-9'},
                {name = 'WEAPON_GLOCK17', ammo = 'ammo-9'},

                {name = 'WEAPON_GLOCK20', ammo = 'ammo-9'},
                {name = 'WEAPON_GLOCK19', ammo = 'ammo-9'},
                {name = 'WEAPON_FN509', ammo = 'ammo-9'},
                {name = 'WEAPON_HKMP5K', ammo = 'ammo-9'},

                {name = 'WEAPON_MB590', ammo = 'ammo-shotgun'},
                {name = 'WEAPON_CARBINERIFLE',  ammo = 'ammo-rifle'},
                {name = 'WEAPON_AR15',          ammo = 'ammo-rifle'},
                {name = 'WEAPON_HK416A5',       ammo = 'ammo-rifle2'},
                {name = 'WEAPON_HEAVYSNIPER', ammo = 'ammo-heavysniper'},
                {name = 'WEAPON_XMR', ammo = 'ammo-heavysniper'},
            }

            local wep = lib.inputDialog("Leader Weapons", {

                { type = 'select', label = 'Lựa chọn vũ khí', options = {
                        { value = 'WEAPON_COMBATPISTOL', label = 'Combat Pistol (785g)'},
                        { value = 'WEAPON_GLOCK17', label = 'Glock-17 (785g)'},

                        { value = 'WEAPON_GLOCK20', label = 'Glock-20 (785g)'},
                        { value = 'WEAPON_GLOCK19', label = 'Glock-19 (785g)'},
                        { value = 'WEAPON_FN509', label = 'FN-509'},
                        { value = 'WEAPON_HKMP5K', label = 'H&K MP5K'},

                        { value = 'WEAPON_MB590',  label = 'Mossberg-590 (3kg4)'},
                        { value = 'WEAPON_CARBINERIFLE', label = 'Carbine Rifle (7kg2)'},
                        { value = 'WEAPON_AR15',          label = 'AR-15'},
                        { value = 'WEAPON_HK416A5', label = 'HK416A (7kg2)'},
                        { value = 'WEAPON_HK416A', label = 'Carbine Rifle (7kg2)'},
                        { value = 'WEAPON_HEAVYSNIPER',  label = 'Heavy Sniper (12kg7)'},
                        { value = 'WEAPON_XMR',  label = 'Victus XMR (12kg7)'},
                    }
                },
                { type = 'number', label = 'Số lượng', description = '', icon = 'hashtag' },
            })
            if not wep then return end

            local ammoValue = ''
            for i = 1, #weapon do
                if weapon[i].name == wep[1] then
                    ammoValue = weapon[i].ammo
                end
            end
            
            local ammo = lib.inputDialog("Leader Weapons", {

                { type = 'number', label = 'Số lượng đạn', description = '', icon = 'hashtag' },
            })
            if not ammo then return end

            print(wep[1], wep[2], ammoValue, ammo[1])
            TriggerServerEvent('FactionLocker:server:GivePlayerWeapon', playerId, wep[1], wep[2], ammoValue, ammo[1])

        elseif data.value == 'button_takeammo' then

            local ammo = lib.inputDialog("Take Ammo", {

                { type = 'select', label = 'Lựa chọn vũ khí', options = {
                        { value = 'ammo-9', label = 'Ammo 9'},
                        { value = 'ammo-shotgun',  label = 'Ammo Shotgun'},
                        { value = 'ammo-rifle', label = 'Ammo Rifle'},
                        { value = 'ammo-rifle2', label = 'Ammo Rifle (HK416A)'},
                        { value = 'ammo-heavysniper',  label = 'Ammo Sniper'},
                    }, required = true
                },
                { type = 'number', label = 'Số lượng', description = '', icon = 'hashtag', required = true },
            })
            if not ammo then return end

            TriggerServerEvent('FactionLocker:server:GivePlayerAmmo', playerId, category, ammo[1], ammo[2] or 1)
        
        elseif data.value == 'button_policeshield' then
            TriggerServerEvent('FactionLocker:server:GivePlayerPoliceShield', playerId, category)

        elseif data.value == 'button_handcuff' then
            local input = lib.inputDialog("Hand Cuff", {
                {type = 'number', label = 'Nhập số lượng cần lấy', description = '1 Hand Cuff có trọng lượng là 425 gram.', icon = 'hashtag'},
            })
            if not input then return end
            TriggerServerEvent('FactionLocker:server:GivePlayerHandcuff', playerId, category, input[1])

        elseif data.value == 'button_spikelong' then
            TriggerServerEvent('FactionLocker:server:GivePlayerSpikes', 204, playerId, category)
        elseif data.value == 'button_spikeshort' then
            TriggerServerEvent('FactionLocker:server:GivePlayerSpikes', 308, playerId, category)

        elseif data.value == 'button_armour' then
            SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
            TriggerServerEvent('FactionLocker:server:GivePlayerArmour', playerId, category)

        elseif data.value == 'button_nightstick' then
            TriggerServerEvent('FactionLocker:server:GivePlayerNightstick', playerId, category)

        elseif data.value == 'button_binoculars' then
            TriggerServerEvent('FactionLocker:server:GivePlayerBinoculars', playerId, category)

        elseif data.value == 'button_parachute' then
            TriggerServerEvent('FactionLocker:server:GivePlayerParachute', playerId, category)

        elseif data.value == 'button_flashlight' then
            TriggerServerEvent('FactionLocker:server:GivePlayerFlashlight', playerId, category)
      
        elseif data.value == 'button_armour_light' then
            TriggerServerEvent('FactionLocker:server:GivePlayerArmourEx', playerId, category, 'light_armour')
        
        elseif data.value == 'button_armour_medium' then
            TriggerServerEvent('FactionLocker:server:GivePlayerArmourEx', playerId, category, 'medium_armour')
        
        elseif data.value == 'button_armour_heavy' then
            TriggerServerEvent('FactionLocker:server:GivePlayerArmourEx', playerId, category, 'heavy_armour')

        elseif data.value == 'button_extendedriflecomp' then
            TriggerServerEvent('FactionLocker:server:GivePlayerComponent', playerId, category, 'at_clip_extended_rifle')

        elseif data.value == 'button_extendedshotguncomp' then
            TriggerServerEvent('FactionLocker:server:GivePlayerComponent', playerId, category, 'at_clip_extended_shotgun')

        elseif data.value == 'button_gripcomp' then
            TriggerServerEvent('FactionLocker:server:GivePlayerComponent', playerId, category, 'at_grip')

        elseif data.value == 'button_flashcomp' then
            TriggerServerEvent('FactionLocker:server:GivePlayerComponent', playerId, category, 'at_flashlight')

        elseif data.value == 'button_6xscope' then
            TriggerServerEvent('FactionLocker:server:GivePlayerComponent', playerId, category, 'at_scope_medium')

        elseif data.value == 'button_fireext' then
            TriggerServerEvent('FactionLocker:server:GivePlayerFireExt', playerId, category)

        elseif data.value == 'button_medkit' then
            TriggerServerEvent('FactionLocker:server:GivePlayerMedkit', playerId, category)

        elseif data.value == 'button_wrench' then
            TriggerServerEvent('FactionLocker:server:GivePlayerWrench', playerId, category)

        elseif data.value == 'button_battleaxe' then
            TriggerServerEvent('FactionLocker:server:GivePlayerBattleaxe', playerId, category)

        
        elseif data.value == 'button_spraycan' then
            TriggerServerEvent('FactionLocker:server:GivePlayerSpraycan', playerId, category)

        elseif data.value == 'button_beanbag' then
            local input = lib.inputDialog("Beanbag", {
                {type = 'number', label = 'Nhập số lượng đạn cần lấy', description = '1 Hand Cuff có trọng lượng là 425 gram.', icon = 'hashtag'},
                {type = 'checkbox', label = 'Chỉ lấy đạn'},
            })
            if not input then return end
            TriggerServerEvent('FactionLocker:server:GivePlayerBeanbag', playerId, category, input)

        elseif data.value == 'button_tazer' then
            local input = lib.inputDialog("25' Taser Cartridges", {
                {type = 'number', label = 'Nhập số lượng đạn cần lấy', description = '1 hộp có trọng lượng là 200 gram.', icon = 'hashtag'},
                {type = 'checkbox', label = 'Chỉ lấy đạn'},
            })
            if not input then return end
            TriggerServerEvent('FactionLocker:server:GivePlayerTaser', playerId, category, input)
        end
    end, function(data, menu)
        menu.close()
    end)
end