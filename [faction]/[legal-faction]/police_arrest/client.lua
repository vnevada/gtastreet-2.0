local v = exports.core_function
local prisonCoords = vector3(1779.708252, 2573.919434, 48.579460)
local dict = "mp_arresting"
local anim = "idle"
local flags = 49

RegisterNetEvent('PoliceArrest:client:SetPlayerToPrison', function(playerId, targetId, data)
    ESX.TriggerServerCallback('PoliceArrest:server:SetPlayerToPrison', function(cb)
        if cb.results == 'done' then
            SetEntityCoords(GetPlayerPed(GetPlayerFromServerId(targetId)), prisonCoords.x, prisonCoords.y, prisonCoords.z)
            SetEntityHeading(GetPlayerPed(GetPlayerFromServerId(targetId)), 0.72)
            v:SendClientMessage(targetId, 255, 255, 255, '~s~Welcome to ~y~Boilingbroke Prison~s~.')

            time = ''
            if data[3] > 0 then time = data[3] .. ' giờ '
            else time = '' end
            if data[4] > 0 then time = ('%s%s phút'):format(time, data[4])
            else time = '1 phút' end
          
            v:SendClientMessage(targetId, 255, 255, 255, ('~s~Bạn đã bị phạt ~y~%s~s~ ở nhà tù này bởi ~y~Officer %s~s~.'):format(time, cb.officer))
            v:SendClientMessage(targetId, 255, 255, 255, ('~s~Lý do: ~y~%s~s~.'):format(data[1]))

            if LocalPlayer.state.handCuff then
                ClearPedTasksImmediately(PlayerPedId())
                LocalPlayer.state:set('handCuff', false, true)
                SetEnableHandcuffs(PlayerPedId(), false)
            end

            TriggerServerEvent('AdminLog:server:AddLog', 'arrest', 'green', ('%s đã Arrest %s'):format(cb.officer, cb.victim), ('Thời gian: %s\nLý do: %s'):format(time, data[1]))

            TriggerServerEvent('PoliceArrest:server:GetPlayerInventory', targetId, data[2], time, cb.officer)
        else
            v:SendErrorMessage(playerId, 'Đối tượng ~r~không xác định~w~, hãy ~r~đứng gần~w~ và ~r~nhìn về hướng đối tượng~w~ muốn bắt giam.')
        end
    end, playerId, targetId, data)
end)

local ArrestData = {}
local CLIENT = {}

function draw3dText(coords, text)
    SetTextColour(95, 123, 153, 255)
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

local InArrest = false

function IsPlayerInArrest()
    return InArrest
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if json.encode(ArrestData) == '[]' then
            CLIENT:UpdateArrestPoint()
            Sleep = 100
        else
            for i = 1, #ArrestData do
                local coords = json.decode(ArrestData[i].coords)
                local playerCoords = GetEntityCoords(PlayerPedId())
                local arrestCoords = vector3(coords.x, coords.y, coords.z)
                local dist = #(playerCoords - arrestCoords)
                if dist < 20 then
                    Sleep = 5
                    if dist < 3.5 then
                        if not InArrest then InArrest = true end
                        draw3dText(arrestCoords, ('['..ArrestData[i].name..'] Arrest Point #%s~n~~w~/arrest'):format(ArrestData[i].id))
                    else
                        if InArrest then InArrest = false end
                    end
                    DrawMarker(1, arrestCoords - vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 95, 123, 153, 255, false, false, 2, true, false, false, false)
                end
            end
        end
        Wait(Sleep)
    end
end)

RegisterNetEvent('PoliceArrest:client:UpdateArrestPoint', function(data)
    ArrestData = data
end)

function CLIENT:UpdateArrestPoint()
    ArrestData = lib.callback.await('PoliceArrest:callback:UpdateArrestPoint', source)
    return true
end

function CLIENT:GetArrestCoords(arrestId)
    for i = 1, #ArrestData do
        if ArrestData[i].id == arrestId then
            local coords = json.decode(ArrestData[i].coords)
            local arrestCoords = vector3(coords.x, coords.y, coords.z)
            return arrestCoords
        end
    end
end

RegisterCommand('arrestconfig', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    CLIENT:ShowMenu(playerId)
end)

function CLIENT:ShowMenu(playerId)
    CLIENT:UpdateArrestPoint()
    local elements = {
        head = {'#', 'Arrest', ''},
        rows = {}
    }

    for i = 1, #ArrestData do
        table.insert(elements.rows, {
            data = {id = ArrestData[i].id},
            cols = {
                'Arrest #'..ArrestData[i].id, ArrestData[i].name, '{{Goto|button_goto}} {{Edit|button_edit}} {{Delete|button_delete}}',
            }
        })
    end

    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '{{Tạo|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'arrest_showmenu', elements, function(data, menu)
        if data.value == 'button_create' then
            local coords = GetEntityCoords(PlayerPedId())
            local input = lib.inputDialog('Nhập tên cho Arrest', {
                {type = 'input', label = 'Name', description = 'Nên nhập tên của Faction, e.g. LSPD, LSSD...', required = true},
            })
            if not input then return end
            TriggerServerEvent('PoliceArrest:server:CreateArrest', playerId, input[1], coords)
            menu.close()
            Wait(200)
            CLIENT:ShowMenu(playerId)
        elseif data.value == 'button_goto' then
            SetEntityCoords(PlayerPedId(), CLIENT:GetArrestCoords(data.data.id))
        elseif data.value == 'button_edit' then
            local input = lib.inputDialog('Điều chỉnh Arrest', {
                {type = 'input', label = 'Name', description = 'Nên nhập tên của Faction, e.g. LSPD, LSSD...'},
                {type = 'checkbox', label = 'Dịch chuyển Arrest đến vị trí của bạn'},
            })
            if not input then return end
            if input[2] then input[2] = GetEntityCoords(PlayerPedId()) end

            TriggerServerEvent('PoliceArrest:server:EditArrest', data.data.id, input)
            menu.close()
            Wait(200)
            CLIENT:ShowMenu(playerId)
        elseif data.value == 'button_delete' then
            TriggerServerEvent('PoliceArrest:server:DeleteArrest', data.data.id)
            menu.close()
            Wait(200)
            CLIENT:ShowMenu(playerId)
        end
    end, function(data, menu)
        menu.close()
    end)
end

RegisterNetEvent('PoliceArrest:client:SetPlayerStateBag', function(data)
    LocalPlayer.state:set('InPrison', true, true)
    LocalPlayer.state:set('PrisonTimeLeft', data, true)

    Wait(5000)
    TriggerEvent('vPrison:client:ReupdateClothing')
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.InPrison and not LocalPlayer.state.OOCPrison then
                local timeLeft = LocalPlayer.state.PrisonTimeLeft
                if timeLeft > 0 then
                    LocalPlayer.state:set('PrisonTimeLeft', timeLeft - 1, true)
                else
                    CLIENT:ReleasePlayer()
                end
            end
        end
    end
end)

function CLIENT:ReleasePlayer()
    local playerId = GetPlayerServerId(PlayerId())
    v:SendClientMessage(playerId, 255, 255, 255, '~s~Bạn đã được trả ~y~tự do~s~, hãy trở thành công dân tốt trong tương lai nhé.')
    SetEntityCoords(PlayerPedId(), 1840.142334, 2594.958984, 45.952309)
    SetEntityHeading(PlayerPedId(), 174.12)
    LocalPlayer.state:set('PrisonTimeLeft', nil, true)
    LocalPlayer.state:set('InPrison', nil, true)
    TriggerServerEvent('PoliceArrest:server:GetPlayerArrestLocker', playerId)
end

local locker = vector3(1840.344, 2579.764, 46.014)

RegisterCommand('takeitem', function(source)
    TakeItem()
end)

function TakeItem()
    local playerId = GetPlayerServerId(PlayerId())
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local dist = #(playerCoords - locker)

    if dist > 3 then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở tại~w~ sảnh Boilingbroke Prison.') end

    ESX.TriggerServerCallback('PoliceArrest:server:SetPlayerInventory', function(cb)
        if cb.fail then
            v:SendErrorMessage(playerId, cb.fail)
        else
            v:SendClientMessage(playerId, 255, 255, 255, '~y~[Boilingbroke Prison]~w~ Bạn ~g~đã lấy~w~ lại đồ dùng cá nhân sau khi ra tù.')
        end
    end, playerId)
end

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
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

Citizen.CreateThread(function()
    while true do
        Wait(1)
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local dist = #(playerCoords - locker)

        if dist < 10 then
            Draw3DText(locker, '~b~/takeitem~n~~c~de lay lai vat pham')
			if dist < 3 then
                if IsControlPressed(1, 38) then
                    TakeItem()
                    Wait(5000)
                end
            end
            DrawMarker(1, locker-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 66, 135, 245, 120, false, true, 2, false, nil, nil, false)
        end
    end
end)