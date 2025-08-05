local Client = {}

RegisterCommand('911', function(source)
    if exports.ox_inventory:GetItemCount('phone') < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Bạn không có điện thoại.') end

    -- ExecuteCommand('ame dang lay dien thoai ra va yeu cau 911.')
    Client.OpenMenu()
end)

function Client.OpenMenu()
    SendNUIMessage({
        display     = true,
        type        = 'newRequest',
        listMenu    = LocalPlayer.state.factionType,
    })
    SetNuiFocus(true, true)
end

RegisterNUICallback('select-menu', function(data, cb)
    
    if data.type == 'newRequest' then
        SendNUIMessage({
            display     = true,
            type        = 'newRequest',
            listMenu    = LocalPlayer.state.factionType,
        })
    elseif data.type == 'viewRequest' then
        SendNUIMessage({
            display     = true,
            type        = 'viewRequest',
            listMenu    = LocalPlayer.state.factionType,
            loadRequest = false,
        })
        local response = lib.callback.await('911Call:server:GetData')
        for i, v in pairs(response) do
            if v.status == 0 and v.type == LocalPlayer.state.factionTag then
                SendNUIMessage({
                    display     = true,
                    type        = 'viewRequest',
                    listMenu    = LocalPlayer.state.factionType,
                    loadRequest = true,
                    
                    id          = v.id,
                    caller      = v.caller,
                    location    = v.location,
                    date        = v.date,
                    handler     = v.handler,
                    content     = v.content,
                    phoneNum    = v.phoneNum
                })
            end
        end
    elseif data.type == 'archiveRequest' then
        SendNUIMessage({
            display     = true,
            type        = 'archiveRequest',
            listMenu    = LocalPlayer.state.factionType,
            loadRequest = false,
        })

        local response = lib.callback.await('911Call:server:GetData')
        for i, v in pairs(response) do
            if v.status == 1 and v.type == LocalPlayer.state.factionTag then
                SendNUIMessage({
                    display     = true,
                    type        = 'archiveRequest',
                    listMenu    = LocalPlayer.state.factionType,
                    loadRequest = true,
                    
                    id          = v.id,
                    caller      = v.caller,
                    location    = v.location,
                    date        = v.date,
                    handler     = v.handler,
                    content     = v.content,
                    phoneNum    = v.phoneNum
                })
            end
        end
    end

    cb('ok')
end)

RegisterNUICallback('new-request', function(data, cb)

    local playerCoords = GetEntityCoords(PlayerPedId())
    local properties = {
        caller   = data.request.citizen,
        type     = data.request.toFaction,
        location = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z)),
        handler  = 'Chưa được xử lý',
        content  = data.request.content,
        coords   = GetEntityCoords(PlayerPedId())
    }

    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent("911Call:server:NewRequest", properties)
    else TriggerServerEvent("911Call:server:NewRequest", properties)
    end

    cb('ok')
end)

RegisterNUICallback('update-request', function(data, cb)
    if data.property.type == 'call' then
        -- local res = lib.callback.await('911Call:server:GetPlayerPhoneNum', source, data.property.value)
        -- if res then
            print('911 Debug: Call to:', data.property.value)
            exports["lb-phone"]:CreateCall({ number = data.property.value })
        -- end

    elseif data.property.type == 'copyNum' then
        lib.setClipboard(data.property.value)
    elseif data.property.type == 'success' then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("911Call:server:UpdateRequest", 'success', data.property.value)
        else TriggerServerEvent("911Call:server:UpdateRequest", 'success', data.property.value)
        end
    elseif data.property.type == 'remove' then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("911Call:server:UpdateRequest", 'remove', data.property.value)
        else TriggerServerEvent("911Call:server:UpdateRequest", 'remove', data.property.value)
        end
    elseif data.property.type == 'accept' then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("911Call:server:UpdateRequest", 'accept', data.property.value)
        else TriggerServerEvent("911Call:server:UpdateRequest", 'accept', data.property.value)
        end
    elseif data.property.type == 'find' then
        local res = lib.callback.await('911Call:server:GetDataFromId', source, data.property.value)

        local coords = json.decode(res[1].coords)
        FindRequest(coords)

        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~b~[911 SYSTEM]~w~ Bạn đã định vị địa điểm của yêu cầu #%s, sử dụng ~y~/911cp~w~ để xóa bỏ Blip trên map.'):format(res[1].id))

    end

    cb('ok')
end)

RegisterNUICallback('close-menu', function(data, cb)
    SendNUIMessage({
        display = false
    })
    SetNuiFocus(false, false)
end)

local FindBlip = nil

function FindRequest(coords)
    RemoveBlip(FindBlip)

    local randomX = math.random(-50, 50)
    local randomY = math.random(-50, 50)
    
    FindBlip = AddBlipForRadius(coords.x+randomX, coords.y+randomY, coords.z, 100.0) -- you can use a higher number for a bigger zone
    
    SetBlipHighDetail(FindBlip, true)
    SetBlipColour(FindBlip, 1)
    SetBlipAlpha(FindBlip, 150)
end

RegisterCommand('911cp', function(source)
    RemoveBlip(FindBlip)
end)