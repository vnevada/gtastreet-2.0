local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local Client = {}


local DescriptionData = {}

function draw3dText(coords, scaleX, font, text)

    local px, py, pz = table.unpack(GetGameplayCamCoords())
    local dist = GetDistanceBetweenCoords(px, py, pz, coords.x, coords.y, coords.z, true)    
    local scale = (1 / dist) * 20
    local fov = (1 / GetGameplayCamFov()) * 100
    local scale = scale * fov   
    SetTextScale(scaleX * scale, scaleX * scale)

    SetTextColour(255, 255, 255, 200)
    SetTextFont(font)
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

RegisterNetEvent('DescriptionMarker:client:SyncDescription', function(data)
    DescriptionData = data
end)

Citizen.CreateThread(function()
    while true do
        local time = 1000
        while json.encode(DescriptionData) == '[]' do
            TriggerServerEvent('DescriptionMarker:server:SyncDescription')
            Citizen.Wait(1000)
        end
        local playerCoords = GetEntityCoords(PlayerPedId())
        for i = 1, #DescriptionData do
            local descriptionCoords = json.decode(DescriptionData[i].coords)
            descriptionCoords = vector3(descriptionCoords.x, descriptionCoords.y, descriptionCoords.z-0.8)
            if #(descriptionCoords - playerCoords) < 10 then
                if #(descriptionCoords - playerCoords) < 2 then
                    draw3dText(descriptionCoords+vector(0.0,0.0,0.1), 0.08, 4, '[E]')
                    time = 0
                    if IsControlPressed(1, 38) then
                        Client.ShowDescription(DescriptionData[i].id, DescriptionData[i].description, DescriptionData[i].image)
                    end
                end
                draw3dText(descriptionCoords, 0.2, 0, '~y~?')
                time = 0
            end
        end
        Citizen.Wait(time)
    end
end)


RegisterCommand('cim', function(source, args)
    Client.CreateDescriptionMenu()
end)

function Client.CreateDescriptionMenu()
    SetNuiFocus(true, true)
	SendNUIMessage({
        display = true,
		create = true,
	})
end

function Client.ShowDescription(id, content, image)
	ESX.TriggerServerCallback('DescriptionMarker:server:GetData', function(cb)
        if cb then
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                check = true,
                id = id,
                content = content,
                image = image,
                owner = true,
            })
        else
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                check = true,
                content = content,
                image = image,
            }) 
        end
    end, id)
end

RegisterNUICallback('createDescription', function(data, cb)
    if string.len(data.date) < 1 then
        SetNuiFocus(false, false)
        v:SendErrorMessage(playerId, 'Bạn ~r~không được bỏ trống~w~ ô Thời gian.')
        cb('ok')
    end
    if tonumber(data.date) < 1 or tonumber(data.date) > 7 then
        SetNuiFocus(false, false)
        v:SendErrorMessage(playerId, 'Thời gian phải ~r~ít nhất là 1 ngày~w~ hoặc chỉ được ~r~nhiều nhất là 7 ngày~w~.')
        cb('ok')
    end

    if string.len(data.content) < 10 then
        SetNuiFocus(false, false)
        v:SendErrorMessage(playerId, 'Nội dung cần phải trên ~r~10 ký tự~w~.')
        cb('ok')
    end
    
    -- if not string.find(data.image, 'i.imgur.com') then
    --     v:SendErrorMessage(playerId, 'Liên kết không hợp lệ, hãy sử dụng liên kết từ trang ~r~imgur.com~w~.')
    --     cb('ok')
    -- end
    TriggerServerEvent('DescriptionMarker:server:Create', playerId, GetEntityCoords(PlayerPedId()), tonumber(data.date), data.content, data.image)
    v:SendClientMessage(playerId, 255, 255, 255, ('~b~Description Marker~w~: Bạn ~b~đã tạo 1 Description Marker~w~ trong ~b~%s ngày~w~, bạn có thể xóa trong phần xem Description (Phím E).'):format(data.date))
	SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback('removeDescription', function(data, cb)
    TriggerServerEvent('DescriptionMarker:server:Remove', data.id)
    v:SendClientMessage(playerId, 255, 255, 255, ('~b~Description Marker~w~: Bạn đã xóa Description Marker #%s.'):format(data.id))
	SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback('escape', function(data, cb)
	SetNuiFocus(false, false)
    cb('ok')
end)

