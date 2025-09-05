local GetPlayerName = GetPlayerName
local GetEntityCoords = GetEntityCoords
local GetPlayerPed = GetPlayerPed
local TriggerClientEvent = TriggerClientEvent
local TriggerEvent = TriggerEvent
local RegisterServerEvent = RegisterServerEvent
local Player = Player
local MySQL = MySQL
local exports = exports

EDITABLE = {}

---@param xPlayer xPlayer
---@return string
EDITABLE.GetBadge = function(xPlayer)
    if not xPlayer then return "0" end
    if not Config.Show.BadgeSystem then return tostring(xPlayer.source) end

    print('[^2INFO^0] [^5QF_MDT^0] REMEMBER TO CONFIGURE GET BADGE SYSTEM (config_editable:24)!')
    return "[01]"
end

EDITABLE.GetRadio = function(id)
    if not Config.Show.Radio then return "0" end
    if not id then return "0" end

    if Config.UsingRadio.pma_voice then
        local plyState = Player(id).state
        local radioChannel = plyState.radioChannel

        if radioChannel == nil or radioChannel == 0 then
            return 'Unknown'
        end

        return tostring(radioChannel)
    else
        return '0'
    end
end

---@param xPlayer xPlayer
---@return int
EDITABLE.GetPhoneNumber = function(identifier)
    if not identifier then return _L('PHONE_UNKNOWN') end

    if Config.Phones.hype_phone then
        if Config.Frameworks.ESX.enabled then
            local SELECT_PHONE_NUMBER = 'SELECT `phone_number` FROM `users` WHERE `identifier` = ?'
            local number = ''

            if not number or number == '' then
                local result = MySQL.Sync.fetchAll(SELECT_PHONE_NUMBER, { identifier })
                if result[1] then
                    number = result[1].phone_number
                end
            end
            
            return number
        elseif Config.Frameworks.QBCore.enabled then
            local SELECT_PHONE_NUMBER = 'SELECT `charinfo` FROM `players` WHERE `citizenid` = ?'
            local number = ''

            if not number or number == '' then
                local result = MySQL.Sync.fetchAll(SELECT_PHONE_NUMBER, { identifier })
                if result[1] then
                    number = json.decode(result[1].phone)
                end
            end
            
            return number
        elseif Config.Frameworks.QBox.enabled then
            local SELECT_PHONE_NUMBER = 'SELECT `charinfo` FROM `players` WHERE `citizenid` = ?'
            local number = ''

            if not number or number == '' then
                local result = MySQL.Sync.fetchAll(SELECT_PHONE_NUMBER, { identifier })
                if result[1] then
                    number = json.decode(result[1].phone)
                end
            end
            
            return number
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.qs_smartphone then
        if Config.Frameworks.ESX.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM users WHERE identifier = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBCore.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBox.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.qs_smartphone_pro then
        return exports['qs-smartphone-pro']:GetPhoneNumberFromIdentifier(identifier, true)
    elseif Config.Phones.yflip_phone then
        return exports["yflip-phone"]:GetPhoneNumberByIdentifier(identifier)
    elseif Config.Phones.yseries_phone then
        return exports["yseries"]:GetPhoneNumberByIdentifier(identifier)
    elseif Config.Phones.lb_phone then
        return exports["lb-phone"]:GetEquippedPhoneNumber(identifier)
    elseif Config.Phones.qb_phone then
        if Config.Frameworks.ESX.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM users WHERE identifier = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBCore.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBox.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.gks_phone_v1 then
        if Config.Frameworks.ESX.enabled then
            local SELECT_PHONE_NUMBER = 'SELECT `phone_number` FROM `gksphone_settings` WHERE `identifier` = ?'
            local number = ''

            if not number or number == '' then
                local result = MySQL.Sync.fetchAll(SELECT_PHONE_NUMBER, { identifier })
                if result[1] then
                    number = result[1].phone_number
                end
            end
            
            return number
        elseif Config.Frameworks.QBCore.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBox.enabled then
            local query = "SELECT JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.phone')) AS phone FROM players WHERE citizenid = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.gks_phone_v2 then
        if Config.Frameworks.ESX.enabled then
            local number = ''
            local data = exports["gksphone"]:GetPhoneDataByCitizenID(identifier)

            if data then
                number = data.phone_number
            end
            
            return number
        elseif Config.Frameworks.QBCore.enabled then
            local number = ''
            local data = exports["gksphone"]:GetPhoneDataByCitizenID(identifier)

            if data then
                number = data.phone_number
            end
            
            return number
        elseif Config.Frameworks.QBox.enabled then
            local number = ''
            local data = exports["gksphone"]:GetPhoneDataByCitizenID(identifier)

            if data then
                number = data.phone_number
            end
            
            return number
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.road_phone then
        local number = exports['roadphone']:getNumberFromIdentifier(identifier)

        if number then
            return number
        else
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.npwd_phone then
        if Config.Frameworks.ESX.enabled then
            local query = "SELECT phone_number AS phone FROM users WHERE identifier = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBCore.enabled then
            local query = "SELECT phone_number AS phone FROM players WHERE id = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        elseif Config.Frameworks.QBox.enabled then
            local query = "SELECT phone_number AS phone FROM players WHERE id = ?"
            local response = MySQL.query.await(query, {identifier})

            if response and #response > 0 then
                local phone = response[1].phone

                if phone ~= nil and phone ~= '' then
                    return phone
                end
            end

            return _L('PHONE_UNKNOWN')
        else
            print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
            return _L('PHONE_UNKNOWN')
        end
    elseif Config.Phones.okok_phone then
        local query = "SELECT phone_number AS phone FROM okokphone_phones WHERE owner = ?"
        local response = MySQL.query.await(query, {identifier})

        if response and #response > 0 then
            local phone = response[1].phone

            if phone ~= nil and phone ~= '' then
                return phone
            else
                return _L('PHONE_UNKNOWN')
            end
        end
    elseif Config.Phones.piotreq_phone then
        local phone = exports['piotreq_phone']:GetNumberFromIdentifier(identifier)

        if phone ~= nil and phone ~= '' then
            return phone
        else
            return _L('PHONE_UNKNOWN')
        end
    else
        print('[^2INFO^0] [^5QF_MDT^0] Please configure [^2EDITABLE.GetPhoneNumber^0]')
        return _L('PHONE_UNKNOWN')
    end
end

---@param time number
---@return string
EDITABLE.ConvertTime = function(time)
    if not time then return "00:00:00" end

    local hours = math.floor(time / 3600)
    local remaining = time % 3600
    local minutes = math.floor(remaining / 60)
    remaining = remaining % 60
    local seconds = remaining

    if hours < 10 then hours = "0" .. tostring(hours) end
    if minutes < 10 then minutes = "0" .. tostring(minutes) end
    if seconds < 10 then seconds = "0" .. tostring(seconds) end

    local answer = hours .. ":" .. minutes .. ":" .. seconds
    
    return answer
end


EDITABLE.GetTime = function(xPlayer)
    --// Add your duty time system
    if not xPlayer then return "0" end
    if not xPlayer.source then return "0" end

    local rank = Player(xPlayer.source).state.RankTimePolice
    
    if rank then return tostring((Player(xPlayer.source).state.RankTimePolice / 60)) end

    return "0"
end

CALLBACKLSPD.RegisterServerCallback('qf_mdt/getCurrentHouse', function(source, cb, value)
    if Config.Properties.esx_property_old then
        local property = MySQL.single.await('SELECT label, name FROM properties WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT owner FROM owned_properties WHERE name = ?', {value})
        if owner and owner.owner then
            local a = MySQL.single.await('SELECT firstname, lastname FROM users WHERE identifier = ?', {owner.owner})
            house_data.data.owned = true
            house_data.data.owner = a.firstname .. ' ' .. a.lastname
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.esx_property_legacy then
        local PropertiesList = LoadResourceFile("esx_property", 'properties.json')
        local Properties = {}

        if PropertiesList then
            Properties = json.decode(PropertiesList)

            for k, v in pairs(Properties) do       
                if v.Name:lower():find(value:lower()) then
                    local house_data = {
                        label = v.Name,
                        name = v.Name,
                        data = {
                            owned = false,
                            owner = '',
                        },
                        notes = {}
                    }

                    local owner = v.Owner

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(v.Owner)

                        if ownerPlayer then
                            house_data.data.owned = true
                            house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            house_data.data.owned = false
                            house_data.data.owner = ''
                        end
                    end

                    local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.Name})
                    if #notes > 0 then
                        for h, j in pairs(notes) do
                            local notes_length = #house_data.notes
                            house_data.notes[notes_length + 1] = {
                                id = j.id,
                                date = j.date,
                                reason = j.note,
                                officer = j.officer
                            }
                        end
                    end

                    cb(house_data)
                end
            end
        end
    elseif Config.Properties.qb_apartments then
        local property = MySQL.single.await('SELECT label, name FROM apartments WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT citizenid FROM apartments WHERE name = ?', {value})

        if owner then
            local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

            if ownerPlayer then
                house_data.data.owned = true
                house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
            else
                house_data.data.owned = false
                house_data.data.owner = ''
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.qs_housing then
        local property = MySQL.single.await('SELECT label, name FROM houselocations WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.loaf_housing then
        local property = MySQL.single.await('SELECT id, propertyid FROM loaf_properties WHERE LOWER(`propertyid`) LIKE "%' .. value .. '%" LIMIT 30')

        local house_data = {
            label = property.id,
            name = property.propertyid,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT owner FROM loaf_properties WHERE propertyid = ?', {value})
        if owner then
            local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

            if ownerPlayer then
                house_data.data.owned = true
                house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
            else
                house_data.data.owned = false
                house_data.data.owner = ''
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.ps_housing then
        local property = MySQL.single.await('SELECT street, property_id FROM properties WHERE LOWER(`street`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.street,
            name = property.property_id,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT owner_citizenid FROM properties WHERE street = ?', {value})
        if owner then
            local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner_citizenid)

            if ownerPlayer then
                house_data.data.owned = true
                house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
            else
                house_data.data.owned = false
                house_data.data.owner = ''
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.bcs_housing then
        local property = MySQL.single.await('SELECT name, identifier FROM house WHERE LOWER(identifier) LIKE "%' .. value:lower() .. '%"')
        local bcs_property = exports.bcs_housing:GetHome(property.identifier)

        local house_data = {
            label = property.name,
            name = property.identifier,
            data = {
                owned = bcs_property.owner and true or false,
                owner = bcs_property.owner and bcs_property.owner or '',
            },
            notes = {}
        }

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', { value })
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end
        
        cb(house_data)
    elseif Config.Properties.nolag_properties then
        local property = MySQL.single.await('SELECT label, address FROM properties WHERE LOWER(`label`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.address,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {value})

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.rx_housing then
        local property = MySQL.single.await('SELECT label FROM rxhousing WHERE LOWER(`label`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.label,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.origen_housing then
        local property = MySQL.single.await('SELECT name FROM origen_housing WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.name,
            name = property.name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.jpr_housing then
        local property = MySQL.single.await('SELECT houseName FROM jpr_housingsystem_houses_realestate WHERE LOWER(`houseName`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.houseName,
            name = property.houseName,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties._0r_houses then
        local property = MySQL.single.await('SELECT * FROM 0r_houses WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.adress .. ' ' .. property.name,
            name = property.name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT owner FROM 0r_houses WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')
        if Config.Frameworks.ESX.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.qbx_properties then
        local property = MySQL.single.await('SELECT property_name FROM properites WHERE LOWER(`property_name`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.property_name,
            name = property.property_name,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        local owner = MySQL.single.await('SELECT owner FROM properites WHERE LOWER(`property_name`) LIKE "%' .. value:lower() .. '%"')
        if Config.Frameworks.ESX.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.ak47_housing then
        value = value:match(": (.+)")
        local property = MySQL.single.await('SELECT id FROM ak47_housing WHERE id = '..value..' LIMIT 30')

        local house_data = {
            label = 'HOUSE: '..property.id,
            name = 'HOUSE: '..property.id,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.ak47_qb_housing then
        value = value:match(": (.+)")
        local property = MySQL.single.await('SELECT id FROM ak47_qb_housing WHERE id = '..value..' LIMIT 30')

        local house_data = {
            label = 'HOUSE: '..property.id,
            name = 'HOUSE: '..property.id,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_qb_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_qb_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT owner FROM ak47_qb_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.oi_housing then
        value = value:match(": (.+)")
        local property = MySQL.single.await('SELECT id FROM oi_housing WHERE id = '..value..' LIMIT 30')

        local house_data = {
            label = 'HOUSE: '..property.id,
            name = 'HOUSE: '..property.id,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }

        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT owner FROM oi_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT owner FROM oi_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT owner FROM oi_housing WHERE LOWER(`owner`) LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    elseif Config.Properties.teamsgg_properties then
        local property = MySQL.single.await('SELECT label, address FROM properties WHERE LOWER(`address`) LIKE "%' .. value:lower() .. '%" LIMIT 30')

        local house_data = {
            label = property.label,
            name = property.address,
            data = {
                owned = false,
                owner = '',
            },
            notes = {}
        }
        if Config.Frameworks.ESX.enabled then
            local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. value:lower() .. '%"')

            if owner then
                local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                if ownerPlayer then
                    house_data.data.owned = true
                    house_data.data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                else
                    house_data.data.owned = false
                    house_data.data.owner = ''
                end
            end
        end

        local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {value})
        if #notes > 0 then
            for h, j in pairs(notes) do
                local notes_length = #house_data.notes
                house_data.notes[notes_length + 1] = {
                    id = j.id,
                    date = j.date,
                    reason = j.note,
                    officer = j.officer
                }
            end
        end

        cb(house_data)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5getCurrentHouse^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

RegisterServerEvent('qf_mdt/searchHouses', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    if Config.Properties.esx_property_old then
        local data = {}

        MySQL.query('SELECT label, name FROM properties WHERE CONCAT(name, " ", label) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM owned_properties WHERE name = ?', {v.name})
                if owner and owner.owner then
                    local a = MySQL.single.await('SELECT firstname, lastname FROM users WHERE identifier = ?', {owner.owner})
                    data[data_length + 1].data.owned = true
                    data[data_length + 1].data.owner = a.firstname .. ' ' .. a.lastname
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.esx_property_legacy then
        local data = {}

        local PropertiesList = LoadResourceFile("esx_property", 'properties.json')
        local Properties = {}

        if PropertiesList then
            Properties = json.decode(PropertiesList)

            for k, v in pairs(Properties) do
                local data_length = #data

                if v.Name:lower():find(value:lower()) then
                    data[data_length + 1] = {
                        label = v.Name,
                        name = v.Name,
                        data = {
                            owned = false,
                            owner = '',
                        },
                        notes = {}
                    }

                    local owner = v.Owner

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(v.Owner)

                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end

                    local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.Name})
                    if #notes > 0 then
                        for h, j in pairs(notes) do
                            local notes_length = #data[data_length + 1].notes
                            data[data_length + 1].notes[notes_length + 1] = {
                                id = j.id,
                                date = j.date,
                                reason = j.note,
                                officer = j.officer
                            }
                        end
                    end

                    TriggerClientEvent('qf_mdt/housesResults', src, data)
                end             
            end
        end
    elseif Config.Properties.qb_apartments then
        local data = {}

        MySQL.query('SELECT label, name FROM apartments WHERE CONCAT(name, " ", label) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT citizenid FROM apartments WHERE name = ?', {value})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.ak47_housing then
        local data = {}
        value = value:match(": (.+)")

        MySQL.query('SELECT id FROM ak47_housing WHERE id = '..value..' LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: ' ..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM ak47_housing WHERE id = ?', {value})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.ak47_qb_housing then
        local data = {}
        value = value:match(": (.+)")

        MySQL.query('SELECT id FROM ak47_qb_housing WHERE id = '..value..' LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: ' ..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM ak47_qb_housing WHERE id = ?', {value})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties._0r_houses then
        local data = {}
        value = value:match(": (.+)")

        MySQL.query('SELECT * FROM 0r_houses WHERE id = '..value..' LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.adress .. ' ' .. v.name,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM 0r_houses WHERE id = ?', {value})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.qbx_properties then
        local data = {}
        MySQL.query('SELECT * FROM properties WHERE LOWER(`property_name`) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.property_name,
                    name = v.property_name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM properties WHERE LOWER(`property_name`) = ?', {value:lower()})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.qs_housing then
        local data = {}

        MySQL.query('SELECT label, name FROM houselocations WHERE CONCAT(name, " ", label) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.oi_housing then
        local data = {}

        MySQL.query('SELECT id FROM oi_housing WHERE id = '..value..' LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: '..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM oi_housing WHERE id = ?', {v.id})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.loaf_housing then
        local data = {}

        MySQL.query('SELECT id, propertyid FROM loaf_properties WHERE CONCAT(id, " ", propertyid) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.id,
                    name = v.propertyid,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM loaf_properties WHERE propertyid = ?', {v.propertyid})
                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.ps_housing then
        local data = {}

        MySQL.query('SELECT street, property_id FROM properties WHERE CONCAT(id, " ", property_id) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.street,
                    name = v.property_id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner_citizenid FROM properties WHERE street = ?', {v.street})
                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner_citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.bcs_housing then
        local data = {}

        MySQL.query('SELECT house.name AS name, house.identifier AS identifier, house_owned.owner AS owner FROM house LEFT JOIN house_owned ON house.identifier = house_owned.identifier WHERE LOWER(house.name) LIKE "%' .. value:lower() .. '%" LIMIT 30', function(result)
            for k, v in pairs(result) do
                local data_length = #data
        
                data[data_length + 1] = {
                    label = v.name,
                    name = v.identifier,
                    data = {
                        owned = v.owner and true or false,
                        owner = v.owner and FRAMEWORK.GetFirstName(v.owner) .. ' ' .. FRAMEWORK.GetLastName(v.owner) or '',
                    },
                    notes = {}
                }
        
                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', { v.name })
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.nolag_properties then
        local data = {}

        MySQL.query('SELECT label, address FROM properties WHERE CONCAT(name, " ", label) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.address,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.label})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.rx_housing then
        local data = {}

        MySQL.query('SELECT label FROM rxhousing WHERE LOWER(`label`) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.label,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.label})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.origen_housing then
        local data = {}

        MySQL.query('SELECT name FROM origen_housing WHERE LOWER(`name`) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.name,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`name`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`name`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`name`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.jpr_housing then
        local data = {}

        MySQL.query('SELECT houseName FROM jpr_housingsystem_houses_realestate WHERE LOWER(`houseName`) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.name,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) LIKE "%' .. v.name:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.teamsgg_properties then
        local data = {}

        MySQL.query('SELECT label, address FROM properties WHERE LOWER(`address`) LIKE "%' .. value:lower() .. '%" LIMIT 30', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.address,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.address})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5searchHouses^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

RegisterServerEvent('qf_mdt/houses', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    if Config.Properties.esx_property_old then
        local data = {}

        MySQL.query('SELECT label, name FROM properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM owned_properties WHERE name = ?', {v.name})
                if owner and owner.owner then
                    local a = MySQL.single.await('SELECT firstname, lastname FROM users WHERE identifier = ?', {owner.owner})
                    data[data_length + 1].data.owned = true
                    data[data_length + 1].data.owner = a.firstname .. ' ' .. a.lastname
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end
            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.esx_property_legacy then
        local data = {}

        local PropertiesList = LoadResourceFile("esx_property", 'properties.json')
        local Properties = {}

        if PropertiesList then
            Properties = json.decode(PropertiesList)

            for k, v in pairs(Properties) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.Name,
                    name = v.Name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = v.Owner

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(v.Owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.Name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end

                TriggerClientEvent('qf_mdt/housesResults', src, data)
            end
        end
    elseif Config.Properties.qb_apartments then
        local data = {}

        MySQL.query('SELECT label, name FROM apartments', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT citizenid FROM apartments WHERE name = ?', {v.name})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.qbx_properties then
        local data = {}

        MySQL.query('SELECT property_name FROM properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.property_name,
                    name = v.property_name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM properties WHERE LOWER(`property_name`) = ?', {v.property_name:lower()})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.ak47_housing then
        local data = {}

        MySQL.query('SELECT id FROM ak47_housing', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: '..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM ak47_housing WHERE name = ?', {v.name})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
        elseif Config.Properties.ak47_qb_housing then
        local data = {}

        MySQL.query('SELECT id FROM ak47_qb_housing', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: '..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM ak47_qb_housing WHERE name = ?', {v.name})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties._0r_houses then
        local data = {}

        MySQL.query('SELECT * FROM 0r_houses', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.adress .. ' ' .. v.name,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM 0r_houses WHERE name = ?', {v.name})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.qs_housing then
        local data = {}

        MySQL.query('SELECT label, name FROM houselocations', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM player_houses WHERE house = ?', {v.name})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.oi_housing then
        local data = {}

        MySQL.query('SELECT id, house FROM oi_housing', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = 'HOUSE: '..v.id,
                    name = 'HOUSE: '..v.id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM oi_housing WHERE id = ?', {v.id})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.loaf_housing then
        local data = {}

        MySQL.query('SELECT id, propertyid FROM loaf_properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.id,
                    name = v.propertyid,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM loaf_properties WHERE propertyid = ?', {v.propertyid})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.ps_housing then
        local data = {}

        MySQL.query('SELECT street, property_id FROM properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.street,
                    name = v.property_id,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner_citizenid FROM properties WHERE street = ?', {v.street})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner_citizenid)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.bcs_housing then
        local data = {}

        MySQL.query('SELECT name, identifier FROM house', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.name,
                    name = v.identifier,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                local owner = MySQL.single.await('SELECT owner FROM house_owned WHERE identifier = ?', {v.identifier})

                if owner then
                    local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)

                    if ownerPlayer then
                        data[data_length + 1].data.owned = true
                        data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                    else
                        data[data_length + 1].data.owned = false
                        data[data_length + 1].data.owner = ''
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.nolag_properties then
        local data = {}

        MySQL.query('SELECT label, address FROM properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.address,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT ownerid AS owner FROM properties WHERE label = ?', {v.label})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.label})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.rx_housing then
        local data = {}

        MySQL.query('SELECT label FROM rxhousing', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.label,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT owner FROM rxhousing WHERE LOWER(`owner`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.owner)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.label})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.origen_housing then
        local data = {}

        MySQL.query('SELECT name FROM origen_housing', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.name,
                    name = v.name,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM origen_housing WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.jpr_housing then
        local data = {}

        MySQL.query('SELECT houseName FROM jpr_housingsystem_houses_realestate', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.houseName,
                    name = v.houseName,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT citizenid FROM jpr_housingsystem_houses_realestate WHERE LOWER(`citizenid`) = ?', {v.name:lower()})

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.citizenid)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.name})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    elseif Config.Properties.teamsgg_properties then
        local data = {}

        MySQL.query('SELECT label, address FROM properties', {}, function(result)
            for k, v in pairs(result) do
                local data_length = #data

                data[data_length + 1] = {
                    label = v.label,
                    name = v.address,
                    data = {
                        owned = false,
                        owner = '',
                    },
                    notes = {}
                }

                if Config.Frameworks.ESX.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBCore.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                elseif Config.Frameworks.QBox.enabled then
                    local owner = MySQL.single.await('SELECT p_owners.identifier AS identifier, p_owners.property_id, p.id, p.address FROM properties_owners p_owners LEFT JOIN properties p ON p_owners.property_id = p.id WHERE p.address LIKE "%' .. v.address:lower() .. '%"')

                    if owner then
                        local ownerPlayer = FRAMEWORK.GetPlayerFromIdentifier(owner.identifier)
    
                        if ownerPlayer then
                            data[data_length + 1].data.owned = true
                            data[data_length + 1].data.owner = FRAMEWORK.GetFirstName(ownerPlayer) .. ' ' .. FRAMEWORK.GetLastName(ownerPlayer)
                        else
                            data[data_length + 1].data.owned = false
                            data[data_length + 1].data.owner = ''
                        end
                    end
                end

                local notes = MySQL.query.await('SELECT id, date, note, officer FROM qf_mdt_housenotes WHERE house_name = ?', {v.address})
                if #notes > 0 then
                    for h, j in pairs(notes) do
                        local notes_length = #data[data_length + 1].notes
                        data[data_length + 1].notes[notes_length + 1] = {
                            id = j.id,
                            date = j.date,
                            reason = j.note,
                            officer = j.officer
                        }
                    end
                end
            end

            TriggerClientEvent('qf_mdt/housesResults', src, data)
        end)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5houses^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/getData', function(source, cb, data)
    if data.type == 'vehicle' then
        local result = {}
        SQL.GetVehicle(data.identifier:upper(), function(results)
            result = results
            local notes = MySQL.query.await('SELECT * FROM qf_mdt_vehicle_notes WHERE plate = ? ORDER BY time DESC', {data.identifier:upper()})
            result.notes = notes or {}
            cb(result)
        end, source)
    elseif data.type == 'citizen' then
        SQL.SearchCitizenIdentifier(data.identifier, function(results)
            local result = {}
        
            if not results[1] then
                cb(nil)
                return
            end
        
            result = results[1]
            result.type = "citizen"
            result.licenses = {}
            for k, v in pairs(Config.CitizenLicenses) do
                result.licenses[v.sqlName] = false
            end

            result.phone = EDITABLE.GetPhoneNumber(data.identifier) or 111111
            
            local fines = MySQL.query.await('SELECT * FROM qf_mdt_fines WHERE identifier = ? ORDER BY date DESC', { data.identifier })
            result.fines = fines or {}
        
            local jails = MySQL.query.await('SELECT * FROM qf_mdt_jails WHERE identifier = ? ORDER BY date DESC', { data.identifier })
            result.jails = jails or {}
        
            local notes = MySQL.query.await('SELECT * FROM qf_mdt_citizen_notes WHERE identifier = ? ORDER BY date DESC', { data.identifier })
            result.notes = notes or {}
        
            result.vehicles = {}
            local vehicles = SQL.GetPlayerVehicles(data.identifier)
        
            if Config.Frameworks.ESX.enabled then
                for i = 1, #vehicles do
                    local vehicle = json.decode(vehicles[i].vehicle).model
                    if vehicle then
                        table.insert(result.vehicles, {
                            plate = vehicles[i].plate,
                            model = SERVER.getVehicleModel(source, vehicle),
                            status = "-"
                        })
                    end
                end

                if Config.Licenses.esx_license then
                    local licenses = MySQL.query.await('SELECT type FROM user_licenses WHERE owner = ?', { data.identifier })
                    for _, v in pairs(licenses) do
                        if result.licenses[v.type] == false then
                            result.licenses[v.type] = true
                        end
                    end
                elseif Config.Licenses.bcs_license then
                    local licenses = MySQL.query.await('SELECT license FROM licenses WHERE owner = ?', { data.identifier })
                    for _, v in pairs(licenses) do
                        if result.licenses[v.license] == false then
                            result.licenses[v.license] = true
                        end
                    end
                elseif Config.Licenses.cs_license then
                    local licenses = exports['cs_license']:GetPlayerLicenses(data.identifier)
                    if type(licenses) == "table" then
                        for _, v in pairs(licenses) do
                            if result.licenses[v.license] == false then
                                result.licenses[v.license] = true
                            end
                        end
                    else
                        print("[QF_MDT] No licenses found for player "..data.identifier.." or returned value is not a table.")
                    end
                end
            elseif Config.Frameworks.QBCore.enabled then
                for i = 1, #vehicles do
                    local vehicle = json.decode(vehicles[i].hash)
                    if vehicle then
                        table.insert(result.vehicles, {
                            plate = vehicles[i].plate,
                            model = SERVER.getVehicleModel(source, json.decode(vehicles[i].hash)),
                            status = "-"
                        })
                    end
                end

                if Config.Licenses.qb_license then
                    local _data = SQL.GetPlayerLicenses(data.identifier)
                    local licenses = json.decode(_data[1].licenses)

                    for k, v in pairs(licenses) do
                        result.licenses[k] = v
                    end
                elseif Config.Licenses.bcs_license then
                    local licenses = SQL.GetPlayerLicenses(data.identifier)
                    
                    for k, v in pairs(licenses) do
                        if result.licenses[v] == false then
                            result.licenses[v] = true
                        end
                    end
                elseif Config.Licenses.cs_license then
                    local licenses = exports['cs_license']:GetPlayerLicenses(data.identifier)
                    if type(licenses) == "table" then
                        for _, v in pairs(licenses) do
                            if result.licenses[v.license] == false then
                                result.licenses[v.license] = true
                            end
                        end
                    else
                        print("[QF_MDT] No licenses found for player "..data.identifier.." or returned value is not a table.")
                    end
                end
            elseif Config.Frameworks.QBox.enabled then
                for i = 1, #vehicles do
                    local vehicle = json.decode(vehicles[i].hash)
                    if vehicle then
                        table.insert(result.vehicles, {
                            plate = vehicles[i].plate,
                            model = SERVER.getVehicleModel(source, json.decode(vehicles[i].hash)),
                            status = "-"
                        })
                    end
                end
                
                if Config.Licenses.qb_license then
                    local _data = SQL.GetPlayerLicenses(data.identifier)
                    local licenses = json.decode(_data[1].licenses)

                    for k, v in pairs(licenses) do
                        result.licenses[k] = v
                    end
                elseif Config.Licenses.bcs_license then
                    local licenses = SQL.GetPlayerLicenses(data.identifier)
                    
                    for k, v in pairs(licenses) do
                        if result.licenses[v] == false then
                            result.licenses[v] = true
                        end
                    end
                elseif Config.Licenses.cs_license then
                    local licenses = exports['cs_license']:GetPlayerLicenses(data.identifier)
                    if type(licenses) == "table" then
                        for _, v in pairs(licenses) do
                            if result.licenses[v.license] == false then
                                result.licenses[v.license] = true
                            end
                        end
                    else
                        print("[QF_MDT] No licenses found for player "..data.identifier.." or returned value is not a table.")
                    end
                end
            else
                print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5getData^0], please open a ticket on our discord server and wait for help with configuration!')
            end
        
            cb(result)
        end)
        
    end
end)

RegisterServerEvent('qf_mdt/addVehicleNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if #data.note >= 250 then xPlayer.showNotification(_L('MAX_MARKS')) return end

    local officer = EDITABLE.GetBadge(xPlayer) .. " " .. FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
    MySQL.insert('INSERT INTO qf_mdt_vehicle_notes (plate, date, note, officer) VALUES (LEFT(?, 100), ?, LEFT(?, 1000), LEFT(?, 100))', {data.plate:upper(), os.time(), data.note, officer})

    if Config.Frameworks.ESX.enabled then
        MySQL.query('SELECT owner, plate, vehicle FROM owned_vehicles WHERE plate = ? LIMIT 1', {data.plate:upper()}, function(results)
            if #SERVER.lastNotes.vehicles > 5 then
                table.remove(SERVER.lastNotes.vehicles, 1)
            end
        
            local ownerIdentifier = SQL.GetVehicleOwnerIdentifier(data.plate:upper())
            local owner = SQL.GetName(ownerIdentifier)
            local vehicle = json.decode(results[1].vehicle).model
        
            table.insert(SERVER.lastNotes.vehicles, {
                model = SERVER.getVehicleModel(src, vehicle),
                plate = data.plate:upper(),
                reason = data.note,
                date = os.time(),
                owner = owner or "",
                officer = officer
            })

            if Config.UseWebhooks then 
                SERVER.SendLog("addVehicleNote", (Config.Webhooks["addVehicleNote"].description):format(GetPlayerName(src), SERVER.getVehicleModel(src, vehicle), data.plate:upper(), data.note))
            end

            SERVER.updateLastNotes(src)
        end)
    elseif Config.Frameworks.QBCore.enabled then
        MySQL.query('SELECT owner, plate, vehicle AS model FROM player_vehicles WHERE plate = ? LIMIT 1', {data.plate:upper()}, function(results)
            if #SERVER.lastNotes.vehicles > 5 then
                table.remove(SERVER.lastNotes.vehicles, 1)
            end
        
            local ownerIdentifier = SQL.GetVehicleOwnerIdentifier(data.plate:upper())
            local owner = SQL.GetName(ownerIdentifier)
            local vehicle = json.decode(results[1].vehicle).model
        
            table.insert(SERVER.lastNotes.vehicles, {
                model = SERVER.getVehicleModel(src, vehicle),
                plate = data.plate:upper(),
                reason = data.note,
                date = os.time(),
                owner = owner or "",
                officer = officer
            })

            if Config.UseWebhooks then 
                SERVER.SendLog("addVehicleNote", (Config.Webhooks["addVehicleNote"].description):format(GetPlayerName(src), SERVER.getVehicleModel(src, vehicle), data.plate:upper(), data.note))
            end

            SERVER.updateLastNotes(src)
        end)
    elseif Config.Frameworks.QBox.enabled then
        MySQL.query('SELECT owner, plate, vehicle AS model FROM player_vehicles WHERE plate = ? LIMIT 1', {data.plate:upper()}, function(results)
            if #SERVER.lastNotes.vehicles > 5 then
                table.remove(SERVER.lastNotes.vehicles, 1)
            end
        
            local ownerIdentifier = SQL.GetVehicleOwnerIdentifier(data.plate:upper())
            local owner = SQL.GetName(ownerIdentifier)
            local vehicle = json.decode(results[1].vehicle).model
        
            table.insert(SERVER.lastNotes.vehicles, {
                model = SERVER.getVehicleModel(src, vehicle),
                plate = data.plate:upper(),
                reason = data.note,
                date = os.time(),
                owner = owner or "",
                officer = officer
            })

            if Config.UseWebhooks then 
                SERVER.SendLog("addVehicleNote", (Config.Webhooks["addVehicleNote"].description):format(GetPlayerName(src), SERVER.getVehicleModel(src, vehicle), data.plate:upper(), data.note))
            end

            SERVER.updateLastNotes(src)
        end)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5addVehicleNote^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

RegisterServerEvent('qf_mdt/addCitizenNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if #data.note >= 250 then xPlayer.showNotification(_L('MAX_MARKS')) return end
    
    if Config.Frameworks.ESX.enabled then
        local officer = EDITABLE.GetBadge(xPlayer) .. " " .. FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
        MySQL.insert('INSERT INTO qf_mdt_citizen_notes (identifier, date, reason, officer) VALUES (LEFT(?, 100), ?, LEFT(?, 1000), LEFT(?, 100))', {data.identifier, os.time(), data.note, officer})
        local name = MySQL.scalar.await('SELECT CONCAT(firstname, " ", lastname) FROM users WHERE identifier = ?', {data.identifier})

        if #SERVER.lastNotes.citizen > 5 then
            table.remove(SERVER.lastNotes.citizen, 1)
        end

        table.insert(SERVER.lastNotes.citizen, {
            name = name or "",
            date = os.time(),
            reason = data.note,
            officer = officer
        })

        if Config.UseWebhooks then 
            SERVER.SendLog("addCitizenNote", (Config.Webhooks["addCitizenNote"].description):format(GetPlayerName(src), name, data.note))
        end

        SERVER.updateLastNotes(src)
    elseif Config.Frameworks.QBCore.enabled then
        local officer = EDITABLE.GetBadge(xPlayer) .. " " .. FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
        MySQL.insert('INSERT INTO qf_mdt_citizen_notes (identifier, date, reason, officer) VALUES (LEFT(?, 100), ?, LEFT(?, 1000), LEFT(?, 100))', {data.identifier, os.time(), data.note, officer})
        
        local player = MySQL.Sync.fetchScalar('SELECT charinfo FROM players WHERE citizenid = ?', {data.identifier})
        local xCH = player
        local playerData = json.decode(xCH)

        if #SERVER.lastNotes.citizen > 5 then
            table.remove(SERVER.lastNotes.citizen, 1)
        end

        table.insert(SERVER.lastNotes.citizen, {
            name = (playerData.firstname .. ' ' .. playerData.lastname) or "",
            date = os.time(),
            reason = data.note,
            officer = officer
        })

        if Config.UseWebhooks then 
            SERVER.SendLog("addCitizenNote", (Config.Webhooks["addCitizenNote"].description):format(GetPlayerName(src), (playerData.firstname .. ' ' .. playerData.lastname) or "", data.note))
        end

        SERVER.updateLastNotes(src)
    elseif Config.Frameworks.QBox.enabled then
        local officer = EDITABLE.GetBadge(xPlayer) .. " " .. FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
        MySQL.insert('INSERT INTO qf_mdt_citizen_notes (identifier, date, reason, officer) VALUES (LEFT(?, 100), ?, LEFT(?, 1000), LEFT(?, 100))', {data.identifier, os.time(), data.note, officer})
        
        local player = MySQL.Sync.fetchScalar('SELECT charinfo FROM players WHERE citizenid = ?', {data.identifier})
        local xCH = player
        local playerData = json.decode(xCH)

        if #SERVER.lastNotes.citizen > 5 then
            table.remove(SERVER.lastNotes.citizen, 1)
        end

        table.insert(SERVER.lastNotes.citizen, {
            name = (playerData.firstname .. ' ' .. playerData.lastname) or "",
            date = os.time(),
            reason = data.note,
            officer = officer
        })

        if Config.UseWebhooks then 
            SERVER.SendLog("addCitizenNote", (Config.Webhooks["addCitizenNote"].description):format(GetPlayerName(src), (playerData.firstname .. ' ' .. playerData.lastname) or "", data.note))
        end

        SERVER.updateLastNotes(src)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5addCitizenNote^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

RegisterServerEvent('qf_mdt/submitFine', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer or not Config.Jobs.OnDuty[xPlayer.job.name] or not data.identifier or not Config.Jobs.ShowFines then return end

    local zPlayer

    if data.id then
        zPlayer = data.id
    else
        local zTarget = FRAMEWORK.GetPlayerFromIdentifier(data.identifier)
        if zTarget then
            if Config.Frameworks.ESX.enabled then
                zPlayer = FRAMEWORK.GetPlayerFromId(zTarget.source)
            elseif Config.Frameworks.QBCore.enabled or Config.Frameworks.QBox.enabled then
                zPlayer = FRAMEWORK.GetPlayerFromId(zTarget.PlayerData.source)
            else
                print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5submitFine - Get zTarget^0], please open a ticket on our discord server and wait for help with configuration!')
            end
        end
    end

    if not zPlayer then  xPlayer.showNotification(_L('PLAYER_NOT_AVAILABLE')) return end

    if not data.export then
        local dist = #(GetEntityCoords(GetPlayerPed(xPlayer.source)) - GetEntityCoords(GetPlayerPed(zPlayer.source)))
        if dist > Config.MaxDistanceToJailFine then
            return xPlayer.showNotification(_L('PLAYER_TOO_FAR'))
        end
    end

    if xPlayer.source == zPlayer.source then return xPlayer.showNotification(_L('SAME_PEOPLE')) end

    local fine = data.fine or 0

    if fine <= 0 then return end

    local bossCut = fine * Config.Society.percentToBoss
    local workerCut = fine * Config.Society.percentToWorker

    if Config.Billings.esx_society then
        TriggerEvent('esx_addonaccount:getSharedAccount', Config.Society.name, function(account)
            if account then account.addMoney(bossCut) end
        end)

        xPlayer.addAccountMoney('bank', workerCut)
        zPlayer.removeAccountMoney('bank', fine)
    elseif Config.Billings.vms_bossmenu then
        exports['vms_bossmenu']:addMoney(Config.Society.jobname, bossCut, function()
            zPlayer.removeAccountMoney('bank', fine)
        end)
    elseif Config.Billings.qb_banking then
        exports['qb-banking']:AddMoney(Config.Society.name, bossCut, data.reason)
        zPlayer.removeAccountMoney('bank', fine)
    elseif Config.Billings.bcs_CompanyManager then
        TriggerEvent('bill:createBill', zPlayer.source, 5000, Config.Society.label, {
            label = Config.Society.label,
            job = Config.Society.jobname,
            identifier = Config.Society.jobname,
        })
    elseif Config.Billings.okokBanking then
        exports['okokBanking']:AddMoney(Config.Society.name, bossCut)
        zPlayer.removeAccountMoney('bank', fine)
    elseif Config.Billings.okokBilling then
        TriggerEvent("okokBilling:CreateCustomInvoice", zPlayer.source, fine, "Fine", Config.Society.label, Config.Society.name, Config.Society.name)
    elseif Config.Billings.codemBilling then
        exports['codem-billing']:createBilling(xPlayer.source, zPlayer.source, fine, data.reason, Config.Society.name)
    elseif Config.Billings.brutal_billing then
        TriggerEvent('brutal_billing:server:CreateInvoice', xPlayer.source, zPlayer.source, data.reason, fine, 'Fine', Config.Society.name)
    elseif Config.Billings.peleg_billing then
        TriggerClientEvent('qf_mdt/peleg_billing', xPlayer.source, {
            cid = zPlayer.source,
            reason = data.reason,
            amount = fine,
        })
    elseif Config.Billings.esx_billing then
        MySQL.insert('INSERT INTO billing (identifier, sender, target_type, target, label, amount) VALUES (?, ?, ?, ?, ?, ?)', {
            zPlayer.identifier, xPlayer.identifier, 'society', Config.Society.name, 'Fine', fine
        })
    elseif Config.Billings.qs_billing then
        exports['qs-billing']:ServerCreateInvoice(zPlayer.source, 'Fine', data.reason, fine, true, false, true, false, 'police')
    elseif Config.Billings.cs_billing then
        exports['cs_billing']:createBill({
            playerID = zPlayer.source,
            society = Config.Society.name,
            society_name = Config.Society.label,
            amount = fine,
            senderID = xPlayer.source,
            title = 'Police Invoice',
            notes = data.reason
        })
    elseif Config.Billings.zerio_invoice then
        exports["zerio-invoice"]:NewInvoice({
            type = "player",
            sendDate = os.date("%Y/%m/%d %X"),
            dueDate = os.date("%Y/%m/%d %X"),
            receiver = zPlayer.identifier,
            senderJob = xPlayer.job.name,
            senderPlayer = xPlayer.identifier,
            reason = data.reason,
            category = "Police Fine",
            products = {{ price = fine, description = data.reason, quantity = 1 }}
        })
    elseif Config.Billings.tgg_billing then
        exports["tgg-billing"]:CreateInvoice({
            items = {
                {
                    key = "fine",
                    label = data.reason,
                    price = data.jail,
                    quantity = 1,
                    priceChange = false,
                    quantityChange = false
                }
            },
            total = fine,
            notes = data.reason,
            sender = Config.Society.jobname,
            senderId = xPlayer.identifier,
            senderName = xPlayer.getName(),
            recipientId = zPlayer.identifier,
            recipientName = zPlayer.getName(),
            taxPercentage = 10,
            senderCompanyName = Config.Society.name,
        })
    end

    if Config.Banks.qf_banking then
        TriggerEvent("qf-banking:addBankHistory", zPlayer.source, fine, 'Fine', 'bank', zPlayer.getAccount('bank').money)
        TriggerEvent("qf-banking:addBankHistory", xPlayer.source, workerCut, '% from fine', 'bank', xPlayer.getAccount('bank').money)
    elseif Config.Banks.okokBanking then
        TriggerEvent('okokBanking:AddNewTransaction', Config.Society.label, Config.Society.label, zPlayer.getName(), zPlayer.identifier, fine, data.reason)
    elseif Config.Banks.codeMBanking then
        exports['codem-bank']:addtransaction(zPlayer.source, fine, 'bills')
    elseif Config.Banks.brutal_banking then
        TriggerClientEvent('brutal_banking:client:AddTransaction', zPlayer.source, fine, type, 'Fine')
    elseif Config.Banks.renewed_banking then
        exports['Renewed-Banking']:handleTransaction(zPlayer.identifier, 'Fine', fine, data.reason, xPlayer.getName(), zPlayer.getName(), 'withdraw')
    end

    if data.jail and data.jail > 0 then
        xPlayer.showNotification(_L('JAIL_POLICEMAN', zPlayer.source, FRAMEWORK.GetFirstName(zPlayer), FRAMEWORK.GetLastName(zPlayer), fine, data.jail))
        zPlayer.showNotification(_L('JAIL_PLAYER', xPlayer.source, FRAMEWORK.GetFirstName(xPlayer), FRAMEWORK.GetLastName(xPlayer), fine, data.jail))

        if Config.Jails.pickle_prisons then
            TriggerClientEvent('qf_mdt/pickleSent', xPlayer.source, zPlayer.source, data.jail)
        elseif Config.Jails.rcore_prison then
            exports['rcore_prison']:Jail(zPlayer.source, data.jail, data.reason)
        elseif Config.Jails.brutal_policejob_jail then
            TriggerClientEvent('qf_mdt/brutalSend', xPlayer.source, zPlayer.source, data.reason, data.jail)
        elseif Config.Jails.qb_prison then
            TriggerClientEvent('prison:client:Enter', zPlayer.source, data.jail)
        elseif Config.Jails.esx_jailer_xlem0n then
            TriggerEvent('xlem0n_jailer:wpierdolchuja', xPlayer.source, zPlayer.source, data.jail)
        elseif Config.Jails.esx_qalle_jail then
            TriggerEvent("esx-qalle-jail:jailPlayer", zPlayer.source, data.jail, data.reason)
        elseif Config.Jails.s7pack_jail then
            TriggerClientEvent('qf_mdt/s7packJail', xPlayer.source, zPlayer.source, data.jail, data.reason)
        elseif Config.Jails.tk_jail then
            exports['tk_jail']:jail(zPlayer.source, data.jail)
        elseif Config.Jails.u_jail then
            TriggerClientEvent("u-jail:jailPlayer", zPlayer.source, data.jail)
        elseif Config.Jails.dbl_jail then
            exports['dbl_jail']:JailPlayer(xPlayer.source, zPlayer.source, data.jail, data.reason)
        elseif Config.Jails.xt_prison then
            lib.callback.await('xt-prison:client:enterJail', zPlayer.source, data.jail)
        elseif Config.Jails.p_prison then
            exports['p_policejob']:JailPlayer(xPlayer.source, { player = zPlayer.source, jail = data.jail, fine = fine, data.reason })
        elseif Config.Jails.r_prison then
            exports['r_prison']:JailPlayer(zPlayer.source, data.jail, fine)
        else
            print('[^2INFO] ^0[^5QF_MDT^0] Please configure Jail System! If you are using an unsupported jail system contact us at ticket and we will help you with hooking it up.')
        end

        MySQL.insert('INSERT INTO qf_mdt_jails (identifier, reason, fine, jail, date, officer) VALUES (LEFT(?, 100), LEFT(?, 1000), ?, ?, ?, LEFT(?, 100))', {
            data.identifier, data.reason, fine, data.jail, os.time(), data.officer
        })
    else
        xPlayer.showNotification(_L('FINE_POLICEMAN', zPlayer.source, FRAMEWORK.GetFirstName(zPlayer), FRAMEWORK.GetLastName(zPlayer), fine))
        zPlayer.showNotification(_L('FINE_PLAYER', xPlayer.source, FRAMEWORK.GetFirstName(xPlayer), FRAMEWORK.GetLastName(xPlayer), fine))

        MySQL.insert('INSERT INTO qf_mdt_fines (identifier, reason, fine, date, officer) VALUES (LEFT(?, 100), LEFT(?, 1000), ?, ?, LEFT(?, 100))', {
            data.identifier, data.reason, fine, os.time(), data.officer
        })

            if Config.UseWebhooks then
        SERVER.SendLog("submitFine", (Config.Webhooks["submitFine"].description):format(GetPlayerName(src), bossCut))
    end
    end
end)

RegisterServerEvent('qf_mdt/getHours', function(_src)
    local src = source

    if _src then src = _src end

    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end

    local result = MySQL.single.await('SELECT `time` FROM `qf_mdt_time` WHERE `identifier` = ?', {xPlayer.identifier})
    
    if result and result.time then
        Player(src).state.RankTimePolice = tonumber(result.time)
    else
        MySQL.insert.await('INSERT INTO qf_mdt_time (identifier, name, time) VALUES (?, ?, ?)', {xPlayer.identifier, xPlayer.getName(), 5})
        Player(src).state.RankTimePolice = 5
    end
end)

RegisterServerEvent('qf_mdt/saveHours', function(identifier, hours)
    if not identifier then return end
    if not hours then return end

    MySQL.query('UPDATE qf_mdt_time SET time = ? WHERE identifier = ?', {hours, identifier})
end)

RegisterServerEvent('qf_mdt/saveHours', function(id, mins)
    print('[^2INFO^0] [^5QF_MDT^0] Saved '..mins..'minutes for: '..id)
end)

RegisterCommand('lspd_resthours', function(source)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if xPlayer.job.grade < Config.Jobs.ResetHours then return end

    TriggerClientEvent('qf_mdt/resetHoursPlayer', -1)
    MySQL.query('UPDATE qf_mdt_time SET time = 0')
    xPlayer.showNotification('All of the police hours got reseted')
end, false)

RegisterServerEvent('qf_mdt/resetHoursPlayerX', function(id)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local tPlayer = FRAMEWORK.GetPlayerFromId(id)

    if not xPlayer or not tPlayer then return end

    TriggerClientEvent('qf_mdt/resetHoursPlayer', id)
    MySQL.query('UPDATE qf_mdt_time SET time = 0 WHERE identifier = ?', {tPlayer.identifier})
    xPlayer.showNotification('Police hours for id '..id..' got reseted')
end)

RegisterServerEvent('qf_mdt/giveLicensePlayer', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if xPlayer.job.grade < Config.Jobs.AddRemoveLicense then return end

    if not data.current_data then
        if Config.Licenses.bcs_license then
            local target = FRAMEWORK.GetPlayerFromIdentifier(data.player)
            if target then
                TriggerClientEvent('LicenseManager:addLicense', target.source, data.value, 'police')
            end
        elseif Config.Licenses.cs_license then
            exports['cs_license']:RegisterCard(xPlayer.source, data.value)
        elseif Config.Licenses.qb_license then
            local licenseType = data.value
            local citizenid = data.player

            MySQL.query('SELECT metadata FROM players WHERE citizenid = ?', { citizenid }, function(result)
                if result[1] then
                    local metadata = json.decode(result[1].metadata or '{}')
                    metadata.licences = metadata.licences or {}
                    metadata.licences[licenseType] = true

                    MySQL.update('UPDATE players SET metadata = ? WHERE citizenid = ?', {
                        json.encode(metadata),
                        citizenid
                    })
                end
            end)
        elseif Config.Licenses.esx_license then
            MySQL.query('INSERT INTO user_licenses (type, owner) VALUES (?, ?)', {data.value, data.player})
        elseif Config.Licenses.buty_license then
            exports['Buty-license']:AddLicense(data.player, data.value, 'none')
        end
    else
        if Config.Licenses.bcs_license then
            MySQL.query('DELETE FROM licenses WHERE license = ? AND owner = ?', {data.value, data.player})
        elseif Config.Licenses.cs_license then
            exports['cs_license']:RevokeCard(xPlayer.source, data.value)
        elseif Config.Licenses.qb_license then
            local licenseType = data.value
            local citizenid = data.player

            MySQL.query('SELECT metadata FROM players WHERE citizenid = ?', { citizenid }, function(result)
                if result[1] then
                    local metadata = json.decode(result[1].metadata or '{}')
                    metadata.licences = metadata.licences or {}

                    metadata.licences[licenseType] = false

                    MySQL.update('UPDATE players SET metadata = ? WHERE citizenid = ?', {
                        json.encode(metadata),
                        citizenid
                    })
                end
            end)
        elseif Config.Licenses.esx_license then
            MySQL.query('DELETE FROM user_licenses WHERE type = ? AND owner = ?', {data.value, data.player})
        elseif Config.Licenses.buty_license then
            exports['Buty-license']:RemoveLicense(data.player, data.value, 'none')
        end
    end
end)