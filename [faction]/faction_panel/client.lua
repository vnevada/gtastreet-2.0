local v = exports.core_function
 
local factionData = {}

RegisterNetEvent('FactionPanel:client:UpdateData', function(data)
    factionData = data
end)

function ConvertStringToRGB(string)
    local r, g, b = nil, nil, nil
    local count = 0
    for value in string.gmatch(string, "[^%s]+") do
        if count == 0 then r = string.gsub(value, ',', '')
        elseif count == 1 then g = string.gsub(value, ',', '')
        else b = string.gsub(value, ',', '') end
        count = count + 1
    end
    return r, g, b
end

function RgbMaptoHex(r, g, b)
    local rgb = (r * 0x10000) + (g * 0x100) + b
    return string.format("#%x", rgb)
end

function GetPlayerPermission(playerName)
    local FactionData = exports.faction_panel.ExportFactionData()
    local perms = {
        leader  = false,
        members = false,
        role    = false,
        radio   = false,
        gun     = false,
    }

    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            permission = json.decode(results.permission)
            for i = 1, #permission do
                if permission[i].name == playerName then
                    perms = permission[i]
                end
            end
        end
    end

    if v:GetPlayerAdmin() == 5 then
        perms = {
            leader  = true,
            members = true,
            role    = true,
            radio   = true,
            gun     = true
        }
    end

    return perms
end

RegisterCommand('fedit', function()
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    SetNuiFocus(true, true)
    open = false
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionType', function(cb)
        for i = 1, #cb do
            open = true
            local data = cb[i]
            SendNUIMessage({
                display = true,
                edit    = 'select',
                type    = data.type,
                tag     = data.tag,
                logo    = data.image,
                name    = data.name,
                id      = data.id
            })
        end
    end, 'gov')
    
    if not open then
        SendNUIMessage({
            display = true,
            edit    = 'select',
            nonFaction = true,
        })
    end
    -- if perm.leader then
    --     ShowMenuGeneral(perm)
    -- elseif perm.members then
    --     ShowMenuMembers(perm)
    -- elseif perm.role then
    --     ShowMenuRanks(perm)
    -- end
end)

RegisterNUICallback('SelectGroupType', function(data, cb)
    local open = false
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionType', function(cb)
        for i = 1, #cb do
            open = true
            local data = cb[i]
            SendNUIMessage({
                display = true,
                edit    = 'select',
                type    = data.type,
                tag     = data.tag,
                logo    = data.image,
                name    = data.name,
                id      = data.id
            })
        end
    end, data.type)

    if not open then
        SendNUIMessage({
            display = true,
            edit    = 'select',
            nonFaction = true,
            type = data.type,
        })
    end
    cb('ok')
end)


RegisterNUICallback('SelectFaction', function(data, cb)    
    local perm = GetPlayerPermission(LocalPlayer.state.playerName)

    if exports.core_function:GetPlayerAdmin() == 5 then
        permission = {leader = true, radio = true, role = true, members = true, gun = true}
        ShowMenuGeneral(permission, data.id)
    end
    
    if perm.leader then
        ShowMenuGeneral(perm, data.id)
    elseif perm.members then
        ShowMenuMembers(perm, data.id)
    elseif perm.role then
        ShowMenuRanks(perm, data.id)
    end
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)     
        factionData = cb   
    end, data.id)
    cb('ok')
end)

RegisterNUICallback('SelectMenu', function(data, cb)
    local perm = GetPlayerPermission(LocalPlayer.state.playerName)

    if data.type == 'general' then
        ShowMenuGeneral(perm, data.id)
    elseif data.type == 'members' then
        ShowMenuMembers(perm, data.id)
    elseif data.type == 'permission' then
        ShowMenuPermission(perm, data.id)
    elseif data.type == 'rank' then
        ShowMenuRanks(perm, data.id)
    elseif data.type == 'division' then
        ShowMenuDivisions(perm, data.id)
    end

    cb('ok')
end)

RegisterNUICallback('EditFaction', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditFaction', function(cb)
        if cb then
            ShowMenuGeneral(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
            TriggerServerEvent('FactionPanel:server:UpdateStateBag', data)
        end
    end, data)
    cb('ok')
end)

RegisterNUICallback('EditMembers', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditMembers', function(cb)
        if cb then
            ShowMenuMembers(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
            TriggerServerEvent('FactionPanel:server:UpdateStateBag', data)
        end
    end, data)
    cb('ok')
end)

RegisterNUICallback('EditRank', function(data, cb)
    print(data.type, data)
    ESX.TriggerServerCallback('FactionPanel:server:EditRank', function(cb)
        if cb then
            ShowMenuRanks(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
            TriggerServerEvent('FactionPanel:server:UpdateStateBag', data)
        end
    end, data.type, data)
    cb('ok')
end)

RegisterNUICallback('CreateRank', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditRank', function(cb)
        if cb then
            ShowMenuRanks(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
        end
    end, 'create', data)
    cb('ok')
end)

RegisterNUICallback('EditDivision', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditDivision', function(cb)
        if cb then
            ShowMenuDivisions(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
            TriggerServerEvent('FactionPanel:server:UpdateStateBag', data)
        end
    end, data.type, data)
    cb('ok')
end)

RegisterNUICallback('CreateDivision', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditDivision', function(cb)
        if cb then
            ShowMenuDivisions(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
        end
    end, 'create', data)
    cb('ok')
end)

RegisterNUICallback('EditPermission', function(data, cb)
    -- if data.type == 'update' then
    --     for i = 1, #permission do
    --         if permission[i].name == data.playerName then
    --             permission[i].leader    = data.leader
    --             permission[i].members   = data.members
    --             permission[i].role      = data.role
    --             break
    --         end
    --     end
    -- elseif data.type == 'remove' then
    --     for i = 1, #permission do
    --         if permission[i].name == data.playerName then
    --             table.remove(permission, i)
    --             break
    --         end
    --     end
    -- end
    -- ShowMenuPermission(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
    ESX.TriggerServerCallback('FactionPanel:server:EditPermission', function(cb)
        if cb then
            ShowMenuPermission(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
        end
    end, data.type, data)
    cb('ok')
end)

RegisterNUICallback('CreatePermission', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:EditPermission', function(cb)
        if cb then
            ShowMenuPermission(GetPlayerPermission(LocalPlayer.state.playerName), data.id)
        end
    end, 'create', data)
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })
    cb('ok')
end)

function ShowMenuGeneral(perm, id)
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)
        SetNuiFocus(true, true)
        local data = cb[1]
        SendNUIMessage({
            display = true,
            edit = 'general',
            permission = perm,
            id          = data.id,
            name        = data.name,
            tag         = data.tag,
            type        = data.type,
            logo        = data.image,
            category    = data.category,
            colour      = RgbMaptoHex(ConvertStringToRGB(data.colour)),
        })
    end, id)
end

function ShowMenuMembers(perm, id)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        edit = 'members',
        update = false,
        id = id,
        permission = perm,
    })

    ESX.TriggerServerCallback('FactionPanel:server:GetPlayerData', function(data)        
        playerData = data
        for i = 1, #playerData do
            local groupData = {}
            if factionData[1].type == 'gov' then groupData = json.decode(playerData[i].faction)
            elseif factionData[1].type == 'gang' then groupData = json.decode(playerData[i].gang)
            elseif factionData[1].type == 'business' then groupData = json.decode(playerData[i].business)
            end
            if groupData then
                if groupData.name == factionData[1].name then
                    SendNUIMessage({
                        display = true,
                        edit = 'members',
                        update = true,
                        name = ('%s %s'):format(playerData[i].firstname, playerData[i].lastname),
                        rank = groupData.rank,
                        division = groupData.division
                    })

                    local rankData = json.decode(factionData[1].rank)
                    for r = 1, #rankData do
                        SendNUIMessage({
                            display = true,
                            edit = 'members',
                            updateRank = true,
                            name = ('%s %s'):format(playerData[i].firstname, playerData[i].lastname),
                            rankId = rankData[r].id,
                            rankName = rankData[r].name,
                        })
                    end

                    local divisionData = json.decode(factionData[1].division)
                    for d = 1, #divisionData do
                        SendNUIMessage({
                            display = true,
                            edit = 'members',
                            updateDivision = true,
                            name = ('%s %s'):format(playerData[i].firstname, playerData[i].lastname),
                            divisionId = divisionData[d].id,
                            divisionName = divisionData[d].name,
                        })
                    end

                    SendNUIMessage({
                        display = true,
                        edit = 'members',
                        updateValue = true,
                        name = ('%s %s'):format(playerData[i].firstname, playerData[i].lastname),
                        rank = groupData.rank,
                        division = groupData.division
                    })
                end
            end
        end
    end)
end

function ShowMenuPermission(perm, id)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        edit = 'permission',
        update = false,
        id = id,
        permission = perm,
    })

    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)        
        local data = cb
        local permission = json.decode(data[1].permission)
        for i = 1, #permission do
            SendNUIMessage({
                display = true,
                edit = 'permission',
                update = true,
                name = permission[i].name,
                leader = permission[i].leader,
                members = permission[i].members,
                role = permission[i].role,
                radio = permission[i].radio,
                gun = permission[i].gun,
            })
        end
    end, id)
end

function ShowMenuRanks(perm, id)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        edit = 'rank',
        update = false,
        id = id,
        permission = perm,
        reset = true,
    })

    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)        
        local data = cb
        local rankData = json.decode(data[1].rank)
        for i = 1, #rankData do
            if i == #rankData then
                SendNUIMessage({
                    display = true,
                    edit = 'rank',
                    update = true,
                    rankId = rankData[i].id,
                    rankName = rankData[i].name,
                    canRemove = true,
                })
            else
                SendNUIMessage({
                    display = true,
                    edit = 'rank',
                    update = true,
                    rankId = rankData[i].id,
                    rankName = rankData[i].name
                }) 
            end
        end
    end, id)
end

function ShowMenuDivisions(perm, id)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        edit = 'division',
        update = false,
        id = id,
        permission = perm,
        reset = true,
    }) 
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)        
        local data = cb
        local divisionData = json.decode(data[1].division)
        for i = 1, #divisionData do
            if i == #divisionData then
                SendNUIMessage({
                    display = true,
                    edit = 'division',
                    update = true,
                    divisionId = divisionData[i].id,
                    divisionName = divisionData[i].name,
                    canRemove = true,
                })
            else
                SendNUIMessage({
                    display = true,
                    edit = 'division',
                    update = true,
                    divisionId = divisionData[i].id,
                    divisionName = divisionData[i].name
                }) 
            end
        end
    end, id)
end

RegisterNUICallback('CreateFaction', function(data, cb)
    SendNUIMessage({
        clear = true,
    })
    ESX.TriggerServerCallback('FactionPanel:server:CreateFaction', function(cb)
        if cb then
            ESX.TriggerServerCallback('FactionPanel:server:GetFactionType', function(cb)
                for i = 1, #cb do
                    open = true
                    local data = cb[i]
                    SendNUIMessage({
                        display = true,
                        edit    = 'select',
                        type    = data.type,
                        tag     = data.tag,
                        logo    = data.image,
                        name    = data.name,
                        id      = data.id
                    })
                end
            end, data.type)
            
            if not open then
                SendNUIMessage({
                    display = true,
                    edit    = 'select',
                    nonFaction = true,
                })
            end
        end
    end, data)
    cb('ok')
end)