------------------------------------------------------------------------------------------
--------------------------------------- UPDATE DATA --------------------------------------
------------------------------------------------------------------------------------------

local FactionData = {}

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        -- LoadedFactionData()
    end
end)

function LoadedFactionData(playerId)
    FactionData = MySQL.query.await('SELECT * FROM faction')
    TriggerClientEvent("FactionData:client:UpdateData", playerId, FactionData)
end

RegisterServerEvent("FactionData:server:GetAllData", function(playerId)
    TriggerClientEvent("FactionData:client:UpdateData", playerId, FactionData)
end)

RegisterServerEvent("FactionData:server:UpdateData", function(playerId)
    LoadedFactionData(playerId)
end)

------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

RegisterServerEvent("FactionEdit:server:Create", function(input)
    MySQL.Async.fetchAll('INSERT INTO faction (name, tag, type) VALUES (@name, @tag, @type)', {
        ['@name'] = input.name,
        ['@tag']  = input.tags,
        ['@type'] = input.type
    })
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:CreateRank", function(input, tag)
    MySQL.Async.fetchAll('SELECT rank FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local rank = {}
        if results[1].rank == '[]' then
            rank = {
                { ['id'] = 1, ['name'] = input }
            }
        else
            local exportRank = json.decode(results[1].rank)
            rank = exportRank

            table.insert(rank, {
                ['id'] = #exportRank + 1, ['name'] = input
            })
        end
        MySQL.Async.fetchAll('UPDATE faction SET rank = @rank WHERE tag = @tag', {
            ['@rank'] = json.encode(rank),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:CreateDivision", function(input, tag)
    MySQL.Async.fetchAll('SELECT division FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local division = {}
        if results[1].division == '[]' then
            division = {
                { ['id'] = 1, ['name'] = input }
            }
        else
            local exportDivision = json.decode(results[1].division)
            division = exportDivision

            table.insert(division, {
                ['id'] = #exportDivision + 1, ['name'] = input
            })
        end
        MySQL.Async.fetchAll('UPDATE faction SET division = @division WHERE tag = @tag', {
            ['@division'] = json.encode(division),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)

ESX.RegisterServerCallback('FactionEdit:server:CreatePermission', function(src, cb, input, tag, type)
    MySQL.Async.fetchAll('SELECT * FROM users', {}, function(callback)
        local name = input.name
        local identifier = nil
        for i = 1, #callback do
            local fullName = ('%s %s'):format(callback[i].firstname, callback[i].lastname)
            if fullName == name then
                identifier = callback[i].identifier
            end
        end
        if identifier == nil then return cb({wrongName = true}) end

        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {identifier}, function(result)
            
            MySQL.Async.fetchAll('SELECT * FROM faction WHERE tag = @tag', {
                ['@tag']  = tag,
            }, function(results)
                
                local checkFaction = false
                if type == 'gov' then
                    decode = json.decode(result[1].faction)
                    if decode.name == results[1].name then
                        checkFaction = true
                    end
                elseif type == 'company' then
                    decode = json.decode(cb[1].business)
                    if decode.name == results[1].name then
                        checkFaction = true
                    end
                elseif type == 'gang' then
                    decode = json.decode(cb[1].gang)
                    if decode.name == results[1].name then checkFaction = true end
                end

                if checkFaction == false then cb({wrongGroup = true}) end

                local permission = {}
                if results[1].permission == '[]' then
                    local invite, rank, div, locker, radio = 0, 0, 0, 0, 0
                    if input.invite     == true then invite = 1 end
                    if input.rank       == true then rank   = 1 end
                    if input.division   == true then div    = 1 end
                    if input.locker     == true then locker = 1 end
                    if input.radio      == true then radio    = 1 end

                    if invite == 1 or rank == 1 or div == 1 or locker == 1 or radio == 1 then
                        permission = {
                            { ['name'] = input.name, ['invite'] = invite, ['rank'] = rank, ['division'] = div, ['locker'] = locker, ['radio'] = radio }
                        }
                    end
                else
                    local exportPermission = json.decode(results[1].permission)
                    local checkCurrent = false
                    for i = 1, #exportPermission do
                        if exportPermission[i].name == name then
                            local invite, rank, div, locker, radio = 0, 0, 0, 0, 0
                            if input.invite     == true then invite = 1 end
                            if input.rank       == true then rank   = 1 end
                            if input.division   == true then div    = 1 end
                            if input.locker     == true then locker = 1 end

                            if invite == 1 or rank == 1 or div == 1 or locker == 1 or radio == 1 then
                                exportPermission[i].invite   = invite
                                exportPermission[i].rank     = rank
                                exportPermission[i].division = div
                                exportPermission[i].locker   = locker
                                exportPermission[i].radio    = radio
                            else
                                table.remove(exportPermission, i)
                            end
                            checkCurrent = true
                            permission = exportPermission
                        end
                    end
                    if checkCurrent == false then
                        permission = exportPermission
                        local invite, rank, div, locker, radio = 0, 0, 0, 0, 0
                        if input.invite     == true then invite = 1 end
                        if input.rank       == true then rank   = 1 end
                        if input.division   == true then div    = 1 end
                        if input.locker     == true then locker = 1 end
                        if input.radio      == true then radio = 1 end

                        if invite == 1 or rank == 1 or div == 1 or locker == 1 or radio == 1 then
                            table.insert(permission, {
                                ['name'] = input.name, ['invite'] = invite, ['rank'] = rank, ['division'] = div, ['locker'] = locker, ['radio'] = radio
                            })
                        end
                    
                    end
                end
                MySQL.Async.fetchAll('UPDATE faction SET permission = @permission WHERE tag = @tag', {
                    ['@permission'] = json.encode(permission),
                    ['@tag']  = tag,
                })

                LoadedFactionData()
            end)
        end)
    end)
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:Edit", function(type, input, tag)
    if type == 'name' then
        MySQL.Async.fetchAll('UPDATE faction SET name = @name WHERE tag = @tag', {
            ['@name'] = input,
            ['@tag']  = tag,
        })
    elseif type == 'tag' then
        MySQL.Async.fetchAll('UPDATE faction SET tag = @ntag WHERE tag = @tag', {
            ['@ntag'] = input,
            ['@tag']  = tag,
        })
    elseif type == 'colour' then
        MySQL.Async.fetchAll('UPDATE faction SET colour = @colour WHERE tag = @tag', {
            ['@colour'] = input,
            ['@tag']  = tag,
        })
    elseif type == 'type' then
        MySQL.Async.fetchAll('UPDATE faction SET type = @type WHERE tag = @tag', {
            ['@type'] = input,
            ['@tag']  = tag,
        })
    elseif type == 'category' then
        MySQL.Async.fetchAll('UPDATE faction SET category = @category WHERE tag = @tag', {
            ['@category'] = input,
            ['@tag']  = tag,
        })
    elseif type == 'rank' then
        MySQL.Async.fetchAll('SELECT rank FROM faction WHERE tag = @tag', {
            ['@tag']  = tag,
        }, function(results)
            local rank = {}
            local exportRank = json.decode(results[1].rank)
            rank = exportRank
            for i = 1, #rank do
                if rank[i].id == input.id then
                    rank[i].name = input.name
                end
            end
            MySQL.Async.fetchAll('UPDATE faction SET rank = @rank WHERE tag = @tag', {
                ['@rank'] = json.encode(rank),
                ['@tag']  = tag,
            })
        end)
    elseif type == 'division' then
        MySQL.Async.fetchAll('SELECT division FROM faction WHERE tag = @tag', {
            ['@tag']  = tag,
        }, function(results)
            local division = {}
            local exportDivision = json.decode(results[1].division)
            division = exportDivision
            for i = 1, #division do
                if division[i].id == input.id then
                    division[i].name = input.name
                end
            end
            MySQL.Async.fetchAll('UPDATE faction SET division = @division WHERE tag = @tag', {
                ['@division'] = json.encode(division),
                ['@tag']  = tag,
            })
        end)
    elseif type == 'permission' then
        MySQL.Async.fetchAll('SELECT permission FROM faction WHERE tag = @tag', {
            ['@tag']  = tag,
        }, function(results)
            
            local permission = {}
            local exportPermission = json.decode(results[1].permission)
            permission = exportPermission
            for i = 1, #permission do
                if permission[i].name == input.name then
                    local invite, rank, div, locker, radio = 0, 0, 0, 0, 0
                    if input.invite     == true then invite = 1 end
                    if input.rank       == true then rank   = 1 end
                    if input.division   == true then div    = 1 end
                    if input.locker     == true then locker = 1 end
                    if input.radio      == true then radio = 1 end

                    if invite == 1 or rank == 1 or div == 1 or locker == 1 or radio == 1 then
                        permission[i].invite   = invite
                        permission[i].rank     = rank
                        permission[i].division = div
                        permission[i].locker   = locker
                        permission[i].radio    = radio

                    else
                        table.remove(permission, i)
                    end
                end
            end
            
            MySQL.Async.fetchAll('UPDATE faction SET permission = @permission WHERE tag = @tag', {
                ['@permission'] = json.encode(permission),
                ['@tag']  = tag,
            })
            LoadedFactionData()
        end)
    end
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:Remove", function(type, input, tag)
    if type == 'rank' then
        MySQL.Async.fetchAll('SELECT rank FROM faction WHERE tag = @tag', {
            ['@tag']  = tag,
        }, function(results)
            local rank = {}
            local exportRank = json.decode(results[1].rank)
            rank = exportRank
            for i = 1, #rank do
                if rank[i].id == input then
                    table.remove(rank, i)
                end
            end
            MySQL.Async.fetchAll('UPDATE faction SET rank = @rank WHERE tag = @tag', {
                ['@rank'] = json.encode(rank),
                ['@tag']  = tag,
            })
        end)
    elseif type == 'division' then
        MySQL.Async.fetchAll('SELECT division FROM faction WHERE tag = @tag', {
            ['@tag']  = tag,
        }, function(results)
            local division = {}
            local exportDivision = json.decode(results[1].division)
            division = exportDivision
            for i = 1, #division do
                if division[i].id == input then
                    table.remove(division, i)
                end
            end
            MySQL.Async.fetchAll('UPDATE faction SET division = @division WHERE tag = @tag', {
                ['@division'] = json.encode(division),
                ['@tag']  = tag,
            })
        end)
    end
    LoadedFactionData()
end)

ESX.RegisterServerCallback('FactionEdit:server:GetPlayersFaction', function(src, cb, tag, typee)
    MySQL.Async.fetchAll('SELECT * FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)

        local memberList = {}
        MySQL.Async.fetchAll('SELECT * FROM users', {}, function(player)
            for i = 1, #player do
                local faction
                if typee == 'gov' then faction = json.decode(player[i].faction) end
                if typee == 'gang' then faction = json.decode(player[i].gang) end
                if typee == 'company' then faction = json.decode(player[i].business) end

                if faction.name == results[1].name then

                    local division, rank = 'N/A', 'N/A'
                    local div = json.decode(results[1].division)
                    for d = 1, #div do
                        if tonumber(div[d].id) == tonumber(faction.division) then
                            division = div[d].name
                        end
                    end

                    
                    local rank = json.decode(results[1].rank)
                    for i = 1, #rank do
                        if rank[i].id == faction.rank then
                            rank = rank[i].name
                            break
                        end
                    end
                    
                    -- local rank = json.decode(results[1].rank)
                    -- for r = 1, #rank do
                    --     if tonumber(rank[r].id) == tonumber(faction.rank) then
                    --         rank = rank[r].name
                    --     end
                    -- end
                    table.insert(memberList, {
                        ['name'] = ('%s %s'):format(player[i].firstname, player[i].lastname),
                        ['rank'] = rank,
                        ['div']  = division,
                        ['identifier'] = player[i].identifier
                    })
                end
            end
            Wait(100)
            cb(memberList)
        end)
    end)
end)

RegisterServerEvent("FactionEdit:server:UninvitePlayer", function(identifier, type, info)
    local player = ESX.GetPlayers()
    local playerId
    for i = 1, #player do
        local xPlayer = ESX.GetPlayerFromId(player[i])
        local xKickBy = ESX.GetPlayerFromId(info.kickBy)
        if xPlayer then
            if xPlayer.getName() == info.name then
                playerId = player[i]
                TriggerClientEvent('FactionEdit:client:SCM', player[i], player[i], ('~b~Faction Kicked~w~: Bạn đã bị đuổi ra khỏi tổ chức ~b~%s~w~ bởi ~b~%s~w~.'):format(info.faction, xKickBy.getName()))
            end
        end
    end
    if type == 'gov' then
        local faction = {
            ['name'] = 'Không có',
            ['rank'] = 0,
            ['division'] = 0
        }
        MySQL.Async.fetchAll('UPDATE users SET faction = @faction WHERE identifier = @identifier', {
            ['@faction'] = json.encode(faction),
            ['@identifier']  = identifier,
        })
        TriggerEvent('FactionEvent:server:UpdatePlayerStatebag', playerId)
    elseif type == 'gang' then
        local gang = {
            ['name'] = 'Không có',
            ['rank'] = 0,
            ['division'] = 0
        }
        MySQL.Async.fetchAll('UPDATE users SET gang = @gang WHERE identifier = @identifier', {
            ['@gang'] = json.encode(gang),
            ['@identifier']  = identifier,
        })
        TriggerEvent('GangEvent:server:UpdatePlayerStatebag', playerId)
    elseif type == 'company' then
        local company = {
            ['name'] = 'Không có',
            ['rank'] = 0,
            ['division'] = 0
        }
        MySQL.Async.fetchAll('UPDATE users SET business = @business WHERE identifier = @identifier', {
            ['@business'] = json.encode(company),
            ['@identifier']  = identifier,
        })
    end
end)

RegisterServerEvent("FactionEdit:server:CreateGarage", function(coords, tag)
    MySQL.Async.fetchAll('SELECT garage FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local garage = {}
        if results[1].garage == '[]' then
            garage = {
                { ['id'] = 1, ['coords'] = coords }
            }
        else
            local exportGarage = json.decode(results[1].garage)
            garage = exportGarage

            table.insert(garage, {
                ['id'] = #exportGarage + 1, ['coords'] = coords
            })
        end
        MySQL.Async.fetchAll('UPDATE faction SET garage = @garage WHERE tag = @tag', {
            ['@garage'] = json.encode(garage),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:EditGarage", function(coords, garageId, tag)
    MySQL.Async.fetchAll('SELECT garage FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local garage = json.decode(results[1].garage)
        for i = 1, #garage do
            if garage[i].id == garageId then
                garage[i].coords = coords
            end
        end
        
        MySQL.Async.fetchAll('UPDATE faction SET garage = @garage WHERE tag = @tag', {
            ['@garage'] = json.encode(garage),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:CreateLocker", function(coords, tag)
    MySQL.Async.fetchAll('SELECT locker FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local locker = {}
        if results[1].locker == '[]' then
            locker = {
                { ['id'] = 1, ['coords'] = coords }
            }
        else
            local exportLocker = json.decode(results[1].locker)
            locker = exportLocker

            table.insert(locker, {
                ['id'] = #exportLocker + 1, ['coords'] = coords
            })
        end
        MySQL.Async.fetchAll('UPDATE faction SET locker = @locker WHERE tag = @tag', {
            ['@locker'] = json.encode(locker),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)

RegisterServerEvent("FactionEdit:server:EditLocker", function(coords, lockerId, tag)
    MySQL.Async.fetchAll('SELECT locker FROM faction WHERE tag = @tag', {
        ['@tag']  = tag,
    }, function(results)
        local locker = json.decode(results[1].locker)
        for i = 1, #locker do
            if locker[i].id == lockerId then
                locker[i].coords = coords
            end
        end
        
        MySQL.Async.fetchAll('UPDATE faction SET locker = @locker WHERE tag = @tag', {
            ['@locker'] = json.encode(locker),
            ['@tag']  = tag,
        })
    end)
    LoadedFactionData()
end)