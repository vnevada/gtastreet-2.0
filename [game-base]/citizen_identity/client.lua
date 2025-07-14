local showIdentity = false
local CityHallCoords = vector3(-545.143921, -203.957199, 38.215096)
local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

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
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

Citizen.CreateThread(function()
    CityHall = AddBlipForCoord(CityHallCoords)
    SetBlipSprite(CityHall, 419)
    SetBlipDisplay(CityHall, 4)
    SetBlipScale(CityHall, 1.0)
    SetBlipColour(CityHall, 0)
    SetBlipAsShortRange(CityHall, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Los Santos City Hall")
    EndTextCommandSetBlipName(CityHall)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local playerCoords = GetEntityCoords(PlayerPedId())
        if #(CityHallCoords - playerCoords) < 10 then
            DrawMarker(1, CityHallCoords - vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 35, 135, 207, 255, false, false, 2, true, false, false, false)
            draw3dText(CityHallCoords, 'Su dung ~b~/identity~w~ de dang ky ID Card~n~Phi dang ky: ~g~$100')
            Sleep = 0
        end
        Wait(Sleep)
    end
end)

RegisterCommand('myid', function(src)
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inventory) do
        if tostring(v.name) == 'idcard' then
            local data = {
                mugshot     = v.metadata.mugshot,
                identity    = v.metadata.identity,
                firstName   = v.metadata.firstName,
                lastName    = v.metadata.lastName,
                dateOfBirth = v.metadata.dateOfBirth,
                sex         = v.metadata.sex,
                fullName    = v.metadata.fullName,
                dateOfReg   = v.metadata.dateOfReg
            }
            ShowIdentity(data)
        end
    end
end)

RegisterCommand('showid', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local targetId = tonumber(args[1])
    if type(targetId) ~= 'number' then return v:SendErrorMessage(playerId, "Vui lòng nhập ID người nhận là số.") end

    if exports.ox_inventory:GetItemCount('idcard') < 1 then
        return v:SendErrorMessage(playerId, "Bạn ~r~không có Identity Card~w~ trong người.")
    end
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inventory) do
        if tostring(v.name) == 'idcard' then
            local data = {
                mugshot     = v.metadata.mugshot,
                identity    = v.metadata.identity,
                firstName   = v.metadata.firstName,
                lastName    = v.metadata.lastName,
                dateOfBirth = v.metadata.dateOfBirth,
                sex         = v.metadata.sex,
                fullName    = v.metadata.fullName,
                dateOfReg   = v.metadata.dateOfReg
            }
            TriggerServerEvent('CitizenIdentity:server:ShowPlayerId', targetId, data)
            break
        end
    end
end)

RegisterNetEvent('CitizenIdentity:client:ShowPlayerId', function(data)
    ShowIdentity(data)
end)

RegisterNetEvent('CitizenIdentity:client:UsingItem', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    local alert = lib.alertDialog({
        header = 'Thao tác Identity Card',
        content = 'Bạn muốn đưa ID Card cho người khác xem hay tự xem?',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Đưa',
            cancel = 'Xem'
        }
    })
     
    if alert == 'confirm' then
        local targetId = nil
        local input = lib.inputDialog('Lục soát', {
            {type = 'number', label = 'Nhập ID người chơi', description = 'Bấm phím [Home] để hiển thị ID của người chơi', icon = 'user'},
          })
        if not input then return end


        for i, pid in pairs(ESX.Game.GetPlayers()) do
            targetPed = GetPlayerPed(pid)
            local dist = #(GetEntityCoords(targetPed) - GetEntityCoords(PlayerPedId()))
            print(dist)
            if dist < 3 then
                targetId = input[1]
            end
        end
        if targetId == nil then return v:SendErrorMessage(playerId, '~r~Không thể xác định được~w~ đối tương ở gần bạn để Show Identity Card.') end

        ExecuteCommand('showid ' .. targetId)
    else
        ExecuteCommand('myid')
    end
end)

RegisterCommand('identity', function()
    local playerCoords = GetEntityCoords(PlayerPedId())

    if exports.ox_inventory:GetItemCount('idcard') > 1 then return v:SendErrorMessage(playerId, 'Bạn ~r~đã có ID Card~w~ trong người, bạn không thể đăng ký thêm.') end

    if exports.ox_inventory:GetItemCount('money') < 100 then return v:SendErrorMessage(playerId, 'Bạn ~r~không có đủ $100~w~ để đăng ký ID Card.') end
    if #(CityHallCoords - playerCoords) > 2 then return v:SendErrorMessage(playerId, 'Bạn không ở tại ~r~Los Santos City Hall~w~.') end

    v:SendClientMessage(playerId, 255, 255, 255, '~b~Identity Card~w~: Bạn đang tiến hành đăng ký, ~y~vui lòng chờ~w~ để tiến hành xử lý thẻ...')
    CreateIdentity()
end)

function CreateIdentity()
    mugshot = exports.MugShotBase64:GetMugShotBase64(PlayerPedId(),true)
    TriggerServerEvent('CitizenIdentity:server:CreateIdentity', playerId, mugshot)
    v:SendClientMessage(playerId, 255, 255, 255, '~b~Identity Card~w~: Bạn đã ~b~đăng ký Identity Card~w~ và ~b~chính thức~w~ là công dân tại ~b~Los Santos, San Andreas~w~.')

    if GetResourceState('vTutorial'):find("start") ~= nil and  not exports.vTutorial:CheckPlayerTask('kd3') then
        exports.vTutorial:SetPlayerTask('kd3', true)
        exports.vTutorial:StartTutorial()
    end
end

function ShowIdentity(data)
    showIdentity = true
    SendNUIMessage({
        display = true,
        
        mugshot     = data.mugshot,
        identity    = data.identity,
        firstName   = data.firstName,
        lastName    = data.lastName,
        dateOfBirth = data.dateOfBirth,
        sex         = data.sex,
        fullName    = data.fullName,
        dateOfReg   = data.dateOfReg
    })

    while showIdentity do
        Wait(0)
        if IsControlPressed(0, 177) or IsControlPressed(0, 201) then
            SendNUIMessage({
                display = false,
            })
            showIdentity = false
        end
    end
end

-- exports('idcard', function(data, slot)
--     exports.ox_inventory:useItem(data, function(data)
-- 		if data then
-- 			print(json.encode(data))
-- 		end
-- 	end)
-- end)