local showLicense = false
local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('mylicenses', function(src)
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inventory) do
        if tostring(v.name) == 'licenses' then
            local data = {
                mugshot     = v.metadata.mugshot,
                firstName   = v.metadata.firstName,
                lastName    = v.metadata.lastName,
                dateOfBirth = v.metadata.dateOfBirth,
                sex         = v.metadata.sex,
                car         = v.metadata.car,
                eCar        = v.metadata.eCar,
                boat        = v.metadata.boat,
                plane       = v.metadata.plane,
                PF          = v.metadata.PF,
                dateOfReg   = v.metadata.dateOfReg,
            }
            ShowLicenses(data)
        end
    end
end)

RegisterCommand('showlicenses', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local targetId = tonumber(args[1])
    if type(targetId) ~= 'number' then return v:SendErrorMessage(playerId, "Vui lòng nhập ID người nhận là số.") end

    if exports.ox_inventory:GetItemCount('licenses') < 1 then
        return v:SendErrorMessage(playerId, "Bạn ~r~không có Licenses~w~ trong người.")
    end
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inventory) do
        if tostring(v.name) == 'licenses' then
            local data = {
                mugshot     = v.metadata.mugshot,
                firstName   = v.metadata.firstName,
                lastName    = v.metadata.lastName,
                dateOfBirth = v.metadata.dateOfBirth,
                sex         = v.metadata.sex,
                car         = v.metadata.car,
                eCar        = v.metadata.eCar,
                boat        = v.metadata.boat,
                plane       = v.metadata.plane,
                PF          = v.metadata.PF,
                dateOfReg   = v.metadata.dateOfReg,
            }
            TriggerServerEvent('CitizenLicenses:server:ShowPlayerId', targetId, data)
        end
    end
end)

RegisterNetEvent('CitizenLicenses:client:ShowPlayerId', function(data)
    ShowLicenses(data)
end)

RegisterNetEvent('CitizenLicenses:client:CreateNewLicense', CreateLicenses)

function CreateLicenses()
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inventory) do
        if tostring(v.name) == 'idcard' then
            TriggerServerEvent('CitizenLicenses:server:CreateLicenses', playerId, v.metadata.mugshot)
            break
        end
    end
end

function ShowLicenses(data)
    showLicense = true
    SendNUIMessage({
        display = true,
        mugshot     = data.mugshot,
        firstname   = data.firstName,
        lastname    = data.lastName,
        dob         = data.dateOfBirth,
        sex         = data.sex,
        car         = data.car,
        eCar        = data.eCar,
        boat        = data.boat,
        plane       = data.plane,
        PF          = data.PF,
        dor         = data.dateOfReg,
    })

    while showLicense do
        Wait(0)
        if IsControlPressed(0, 177) or IsControlPressed(0, 201) then
            SendNUIMessage({
                display = false,
            })
            showLicense = false
        end
    end
end

RegisterNetEvent('CitizenLicenses:client:UsingItem', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    local alert = lib.alertDialog({
        header = 'Thao tác Bằng lái',
        content = 'Bạn muốn đưa bằng lái cho người khác xem hay tự xem?',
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
            if dist < 3 then
                targetId = input[1]
            end
        end
        if targetId == nil then return v:SendErrorMessage(playerId, '~r~Không thể xác định được~w~ đối tương ở gần bạn để Show Licenses.') end

        ExecuteCommand('showlicenses ' .. targetId)
    else
        ExecuteCommand('mylicenses')
    end
end)